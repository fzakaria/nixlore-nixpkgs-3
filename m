From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: skip tests on aarch64 and fix build
Date: Fri, 25 Dec 2026 08:59:55 +0000
Message-ID: <607134.rc5053946733@nixpkgs.nixlore.dev>
In-Reply-To: <607134.rc5053557661@nixpkgs.nixlore.dev>
References: <607134@nixpkgs.nixlore.dev> <607134.rc5053557661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607134#discussion_r5053946733
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glances/package.nix b/pkgs/by-name/gl/glances/package.nix
> @@ -93,6 +93,20 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      "test_quitting_does_not_wait_for_the_llm_call"
>      # Upstream pipe handling currently fails under the new 4.5.2 sanitization coverage
>      "test_pipe"
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
> +    "test_a_collection_view_is_keyed_by_primary_key"

My bet. It seems you are right.
I'm using `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` which causes these errors.

I also just tested it with `aarch64-linux` on nixbuild.net and it fails with the following errors:
```
glances-aarch64-linux> =================================== FAILURES ===================================
glances-aarch64-linux> ___________________ test_a_collection_value_is_read_per_item ___________________
glances-aarch64-linux>
glances-aarch64-linux> gl = <glances.api.GlancesAPI object at 0xfffff0e252b0>
glances-aarch64-linux>
glances-aarch64-linux>     def test_a_collection_value_is_read_per_item(gl):
glances-aarch64-linux>         ui = FetchUI(gl, color=False)
glances-aarch64-linux> >       mount = gl.fs.keys()[0]
glances-aarch64-linux>                 ^^^^^^^^^^^^^^^
glances-aarch64-linux> E       IndexError: list index out of range
glances-aarch64-linux>
glances-aarch64-linux> tests/test_fetch.py:92: IndexError
glances-aarch64-linux> ___________________ test_the_default_template_is_v4s_layout ____________________
glances-aarch64-linux>
glances-aarch64-linux> gl = <glances.api.GlancesAPI object at 0xfffff0e252b0>
glances-aarch64-linux>
glances-aarch64-linux>     def test_the_default_template_is_v4s_layout(gl):
glances-aarch64-linux>         text = render(DEFAULT_TEMPLATE, gl, FetchUI(gl, color=False))
glances-aarch64-linux>         for marker in (
glances-aarch64-linux>             "✨",
glances-aarch64-linux>             "💡 LOAD",
glances-aarch64-linux>             "⚡ CPU",
glances-aarch64-linux>             "🧠 MEM",
glances-aarch64-linux>             "💾 DISK",
glances-aarch64-linux>             "📡 NET",
glances-aarch64-linux>             "🔥 TOP PROCESS by CPU",
glances-aarch64-linux>             "🔥 TOP PROCESS by MEM",
glances-aarch64-linux>         ):
glances-aarch64-linux> >           assert marker in text, marker
glances-aarch64-linux> E           AssertionError: 💾 DISK
glances-aarch64-linux> E           assert '💾 DISK' in '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n✨ localhost | Uptime: 59s\n⚙️   64bi...         🧠 5.20MB MEM    ⚡ 0.0% CPU\n━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━\n'
glances-aarch64-linux>
glances-aarch64-linux> tests/test_fetch.py:145: AssertionError
```
