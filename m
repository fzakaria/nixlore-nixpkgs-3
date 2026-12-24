From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastapi: fix CVE-2026-155328
Date: Thu, 24 Dec 2026 18:53:23 +0000
Message-ID: <606996.patch.5c1c174e5aa0@nixpkgs.nixlore.dev>
In-Reply-To: <606996@nixpkgs.nixlore.dev>
References: <606996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606996/commits/5c1c174e5aa071abc6262ad24dec92d961a1ca27
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224185323.y8m3PmeMaV3CncjpU3lPL-eh50cq2QnOtW_3IyFSe74@z>

Backport fastapi/fastapi#16779 to avoid quadratic request parameter
processing. One hunk of the original fix is skipped because our older
version does not include:

https://github.com/fastapi/fastapi/commit/48e43e5cbf82415cd17ec542e67058a9be4db48e

Not-cherry-picked-because: Versions leading to 0.163.2 that includes the
fix include lots of breaking changes.

Assisted-by: Codex, GPT-6.3-Astra medium
---
 .../fastapi/CVE-2026-155328.patch             | 74 +++++++++++++++++++
 .../python-modules/fastapi/default.nix        |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastapi/CVE-2026-155328.patch

diff --git a/pkgs/development/python-modules/fastapi/CVE-2026-155328.patch b/pkgs/development/python-modules/fastapi/CVE-2026-155328.patch
new file mode 100644
index 000000000000..c00020d66563
--- /dev/null
+++ b/pkgs/development/python-modules/fastapi/CVE-2026-155328.patch
@@ -0,0 +1,74 @@
+Backport of https://github.com/fastapi/fastapi/commit/2d64371a2b1a57dc70bcb52b720a313de900b243
+
+In 0.141.1, request_params_to_args handles both models and individual
+parameters. _extract_form_body builds a dict directly, with no separate
+pass over non-model fields to skip.
+
+--- a/fastapi/dependencies/utils.py
++++ b/fastapi/dependencies/utils.py
+@@ -777,6 +777,30 @@ def _get_multidict_value(
+     return value
+
+
++def _get_multidict_extras(
++    received_params: Mapping[str, Any], processed_keys: set[str]
++) -> Iterator[tuple[str, Any]]:
++    if isinstance(received_params, ImmutableMultiDict):
++        # Unlike items(), multi_items() preserves duplicate query and form keys.
++        items = received_params.multi_items()
++    elif isinstance(received_params, Headers):
++        # Headers.items() already includes every occurrence of each header.
++        items = received_params.items()
++    else:
++        for key in received_params:
++            if key not in processed_keys:
++                yield key, received_params.get(key)
++        return
++
++    # Group repeated values once instead of scanning all entries for every key.
++    grouped: dict[str, list[Any]] = {}
++    for key, value in items:
++        if key not in processed_keys:
++            grouped.setdefault(key, []).append(value)
++    for key, values in grouped.items():
++        yield key, values[0] if len(values) == 1 else values
++
++
+ def request_params_to_args(
+     fields: Sequence[ModelField],
+     received_params: Mapping[str, Any] | QueryParams | Headers,
+@@ -827,16 +851,7 @@ def request_params_to_args(
+         # accepting the original alias as an extra header.
+         processed_keys.add(get_validation_alias(field))
+
+-    for key in received_params.keys():
+-        if key not in processed_keys:
+-            if isinstance(received_params, (ImmutableMultiDict, Headers)):
+-                value = received_params.getlist(key)
+-                if isinstance(value, list) and (len(value) == 1):
+-                    params_to_process[key] = value[0]
+-                else:
+-                    params_to_process[key] = value
+-            else:
+-                params_to_process[key] = received_params.get(key)
++    params_to_process.update(_get_multidict_extras(received_params, processed_keys))
+
+     if single_not_embedded_field:
+         field_info = first_field.field_info
+@@ -937,15 +952,9 @@ async def _extract_form_body(
+             value = serialize_sequence_value(field=field, value=results)
+         if value is not None:
+             values[get_validation_alias(field)] = value
+     field_aliases = {get_validation_alias(field) for field in body_fields}
+-    for key in received_body.keys():
+-        if key not in field_aliases:
+-            param_values = received_body.getlist(key)
+-            if len(param_values) == 1:
+-                values[key] = param_values[0]
+-            else:
+-                values[key] = param_values
++    values.update(_get_multidict_extras(received_body, field_aliases))
+     return values
+
+
+ async def request_body_to_args(
diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index 8a3d53fcbab7..3150e66d99bc 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -51,6 +51,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-5P9aDMS7gLti2CBlrucvjgl4Od1mti9ityPdqxI1RIM=";
   };
 
+  patches = [ ./CVE-2026-155328.patch ];
+
   build-system = [ pdm-backend ];
 
   dependencies = [
