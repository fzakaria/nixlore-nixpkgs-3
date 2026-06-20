From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.litestar: 2.21.1 -> 2.23.0
Date: Sat, 20 Jun 2026 01:26:12 +0000
Message-ID: <522435.c4755883380@nixpkgs.nixlore.dev>
In-Reply-To: <522435@nixpkgs.nixlore.dev>
References: <522435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522435#issuecomment-4755883380
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260620012612.veRYxy6bxVCwSSvFVZYCMnWjsCq3C1NMldRQPWyYVnA@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522435`
Commit: `b2eb622ed835b395149d0ef0de7a85e0cc0c5d35`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- netbox_4_4

  :x: 35 packages failed to build:

- litestar (python313Packages.litestar)
- netbox (netbox_4_5)
- netboxPlugins.netbox-attachments (python313Packages.netbox-attachments)
- netboxPlugins.netbox-bgp (python313Packages.netbox-bgp)
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-contract (python313Packages.netbox-contract)
- netboxPlugins.netbox-custom-objects
- netboxPlugins.netbox-data-flows
- netboxPlugins.netbox-documents (python313Packages.netbox-documents)
- netboxPlugins.netbox-floorplan-plugin (python313Packages.netbox-floorplan-plugin)
- netboxPlugins.netbox-interface-synchronization (python313Packages.netbox-interface-synchronization)
- netboxPlugins.netbox-inventory
- netboxPlugins.netbox-lifecycle
- netboxPlugins.netbox-lists
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- netboxPlugins.netbox-plugin-prometheus-sd (python313Packages.netbox-plugin-prometheus-sd)
- netboxPlugins.netbox-qrcode (python313Packages.netbox-qrcode)
- netboxPlugins.netbox-reorder-rack (python313Packages.netbox-reorder-rack)
- netboxPlugins.netbox-routing (python313Packages.netbox-routing)
- netboxPlugins.netbox-secrets
- netboxPlugins.netbox-security
- netboxPlugins.netbox-topology-views (python313Packages.netbox-topology-views)
- python313Packages.cross-web
- python313Packages.datastar-py
- python313Packages.strawberry-django
- python313Packages.strawberry-graphql
- python314Packages.datastar-py
- python314Packages.litestar
- python314Packages.netbox-bgp
- python314Packages.netbox-documents
- python314Packages.netbox-interface-synchronization
- python314Packages.netbox-plugin-prometheus-sd
- python314Packages.netbox-qrcode
- python314Packages.netbox-reorder-rack
- python314Packages.netbox-routing

  :white_check_mark: 3 packages built:

- python313Packages.weaviate-client
- python314Packages.weaviate-client
- spotdl

---

python313Packages.cross-web
<pre>                )
            else:
                raise ValueError(f&quot;Unknown style {style!r}&quot;)

        if ctx is not None:
            paths = &quot;,&quot;.join(sorted(ctx.paths))
            out = f&quot;[paths={paths!r}, handler={ctx.handler!r}&quot;
            if ctx.dependencies:
                out += f&quot;, dependencies={&#x27; -&gt; &#x27;.join(ctx.dependencies[::-1])!r}&quot;
            out += f&quot;] {msg}&quot;
            msg = out

&gt;       warnings.warn(msg, category=LitestarDeprecationWarning, stacklevel=stacklevel)
E       litestar.exceptions.base_exceptions.LitestarDeprecationWarning: [paths=&#x27;/request/{item_id:str}&#x27;, handler=&#x27;handler&#x27;] path parameter &#x27;item_id&#x27; declared using deprecated inferred style. Use &#x27;FromPath[&lt;type&gt;]&#x27; or &#x27;Annotated[&lt;type&gt;, PathParameter(...)]&#x27; instead

/nix/store/hdww3fvirs260d1b4imvai8aax7mqi1a-python3.13-litestar-2.23.0/lib/python3.13/site-packages/litestar/_kwargs/kwargs_model.py:580: LitestarDeprecationWarning
=========================== short test summary info ============================
ERROR tests/testing/clients/test_http_clients.py::test_request_adapter_json[http_client_config6] - litestar.exceptions.base_exceptions.LitestarDeprecationWarning: [paths=&#x27;/request/{item_id:str}&#x27;, handler=&#x27;handler&#x27;] path parameter &#x27;item_id&#x27; declared using deprecated inferred style. Use &#x27;FromPath[&lt;type&gt;]&#x27; or &#x27;Annotated[&lt;type&gt;, PathParameter(...)]&#x27; instead
ERROR tests/testing/clients/test_http_clients.py::test_request_adapter_form_data[http_client_config6] - litestar.exceptions.base_exceptions.LitestarDeprecationWarning: [paths=&#x27;/request/{item_id:str}&#x27;, handler=&#x27;handler&#x27;] path parameter &#x27;item_id&#x27; declared using deprecated inferred style. Use &#x27;FromPath[&lt;type&gt;]&#x27; or &#x27;Annotated[&lt;type&gt;, PathParameter(...)]&#x27; instead
================== 114 passed, 1 skipped, 2 errors in 16.28s ===================</pre>
