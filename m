From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vllm: CPU backend missing on x86
Date: Mon, 21 Dec 2026 23:03:14 +0000
Message-ID: <605750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605750
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

vLLM describes it quite cleanly:
```
Triton is installed, but doesn't include CPU backend. Disabling Triton.
[...]
RuntimeError: vLLM on x86 CPUs requires Triton (triton-cpu).
```
Yes, this is in the +cpu build.

### Steps to reproduce
```
vllm serve
```
### Minimal reproducer
```nix

```
### Expected behaviour

The CPU build of vLLM should be able to do inference on the CPU.

### Screenshots

_No response_

### Relevant log output
```console
Triton is installed, but doesn't include CPU backend. Disabling Triton.
(APIServer pid=3957807) INFO 12-21 23:50:43 [startup.py:38] 
(APIServer pid=3957807) INFO 12-21 23:50:43 [startup.py:38]        █     █     █▄   ▄█
(APIServer pid=3957807) INFO 12-21 23:50:43 [startup.py:38]  ▄▄ ▄█ █     █     █ ▀▄▀ █  version 0.35.0+cpu
(APIServer pid=3957807) INFO 12-21 23:50:43 [startup.py:38]   █▄█▀ █     █     █     █  model   Qwen/Qwen3-0.6B
(APIServer pid=3957807) INFO 12-21 23:50:43 [startup.py:38]    ▀▀  ▀▀▀▀▀ ▀▀▀▀▀ ▀     ▀
(APIServer pid=3957807) INFO 12-21 23:50:43 [startup.py:38] 
(APIServer pid=3957807) INFO 12-21 23:50:43 [startup.py:96] non-default args: {}
(APIServer pid=3957807) INFO 12-21 23:50:54 [model.py:788] Resolved architecture: Qwen3ForCausalLM
(APIServer pid=3957807) INFO 12-21 23:50:54 [model.py:2434] Using max model len 40960
Warning: You are sending unauthenticated requests to the HF Hub. Please set a HF_TOKEN to enable higher rate limits and faster downloads.
(APIServer pid=3957807) INFO 12-21 23:50:55 [kernel.py:601] Final IR op priority after setting platform defaults: IrOpPriorityConfig(rms_norm=['native'], fused_add_rms_norm=['native'], gelu_and_mul_sparse=['native'], rotary_embedding=['native'], rotary_embedding_query_only=['native'])
Traceback (most recent call last):
  File "/nix/store/x3xjs9ndg6xmmd03641ww1bx8xkgk1wp-python3.14-vllm-0.35.0/bin/.vllm-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/x3xjs9ndg6xmmd03641ww1bx8xkgk1wp-python3.14-vllm-0.35.0/lib/python3.14/site-packages/vllm/entrypoints/cli/main.py", line 117, in main
    args.dispatch_function(args)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/x3xjs9ndg6xmmd03641ww1bx8xkgk1wp-python3.14-vllm-0.35.0/lib/python3.14/site-packages/vllm/entrypoints/cli/serve.py", line 157, in cmd
    uvloop.run(run_server(args))
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/njn9ldhpk2bjmvmd7gv83s4cn4y50npn-python3.14-uvloop-0.22.1/lib/python3.14/site-packages/uvloop/__init__.py", line 96, in run
    return __asyncio.run(
           ~~~~~~~~~~~~~^
        wrapper(),
        ^^^^^^^^^^
    ...<2 lines>...
        **run_kwargs
        ^^^^^^^^^^^^
    )
    ^
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/asyncio/runners.py", line 205, in run
    return runner.run(main)
           ~~~~~~~~~~^^^^^^
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/asyncio/runners.py", line 128, in run
    return self._loop.run_until_complete(task)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "uvloop/loop.pyx", line 1518, in uvloop.loop.Loop.run_until_complete
  File "/nix/store/njn9ldhpk2bjmvmd7gv83s4cn4y50npn-python3.14-uvloop-0.22.1/lib/python3.14/site-packages/uvloop/__init__.py", line 48, in wrapper
    return await main
           ^^^^^^^^^^
  File "/nix/store/x3xjs9ndg6xmmd03641ww1bx8xkgk1wp-python3.14-vllm-0.35.0/lib/python3.14/site-packages/vllm/entrypoints/launchers/api_server/entry.py", line 176, in run_server
    await run_server_worker(listen_address, sock, args, **uvicorn_kwargs)
  File "/nix/store/x3xjs9ndg6xmmd03641ww1bx8xkgk1wp-python3.14-vllm-0.35.0/lib/python3.14/site-packages/vllm/entrypoints/launchers/api_server/entry.py", line 190, in run_server_worker
    async with build_async_engine_client(
               ~~~~~~~~~~~~~~~~~~~~~~~~~^
        args,
        ^^^^^
        client_config=client_config,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ) as engine_client:
    ^
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/contextlib.py", line 214, in __aenter__
    return await anext(self.gen)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/x3xjs9ndg6xmmd03641ww1bx8xkgk1wp-python3.14-vllm-0.35.0/lib/python3.14/site-packages/vllm/entrypoints/launchers/api_server/entry.py", line 60, in build_async_engine_client
    async with build_async_engine_client_from_engine_args(
               ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        engine_args,
        ^^^^^^^^^^^^
        usage_context=usage_context,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
        client_config=client_config,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    ) as engine:
    ^
  File "/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/lib/python3.14/contextlib.py", line 214, in __aenter__
    return await anext(self.gen)
           ^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/x3xjs9ndg6xmmd03641ww1bx8xkgk1wp-python3.14-vllm-0.35.0/lib/python3.14/site-packages/vllm/entrypoints/launchers/api_server/entry.py", line 82, in build_async_engine_client_from_engine_args
    vllm_config = engine_args.create_engine_config(usage_context=usage_context)
  File "/nix/store/x3xjs9ndg6xmmd03641ww1bx8xkgk1wp-python3.14-vllm-0.35.0/lib/python3.14/site-packages/vllm/engine/arg_utils.py", line 2948, in create_engine_config
    config = VllmConfig(
        model_config=model_config,
    ...<31 lines>...
        shutdown_timeout=self.shutdown_timeout,
    )
  File "/nix/store/0hj2glg865rq9w0ls5zh72bmas3hkg77-python3.14-pydantic-2.13.4/lib/python3.14/site-packages/pydantic/_internal/_dataclasses.py", line 121, in __init__
    s.__pydantic_validator__.validate_python(ArgsKwargs(args, kwargs), self_instance=s)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/x3xjs9ndg6xmmd03641ww1bx8xkgk1wp-python3.14-vllm-0.35.0/lib/python3.14/site-packages/vllm/config/vllm.py", line 2198, in __post_init__
    current_platform.check_and_update_config(self)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/x3xjs9ndg6xmmd03641ww1bx8xkgk1wp-python3.14-vllm-0.35.0/lib/python3.14/site-packages/vllm/platforms/cpu.py", line 261, in check_and_update_config
    raise RuntimeError("vLLM on x86 CPUs requires Triton (triton-cpu).")
RuntimeError: vLLM on x86 CPUs requires Triton (triton-cpu).
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.8, NixOS, 27.05 (Axolotl), 27.05pre1139489.a349d4b3ce42`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/phsxafg6i9ifg1rf69dahmdmszgywnjc-nixos/nixos`

### Notify maintainers

@happysalada @CertainLach @daniel-fahey @LunNova

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/605750
