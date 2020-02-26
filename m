From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chromium: 80.0.3987.116 -> 80.0.3987.122
Date: Wed, 26 Feb 2020 18:28:30 +0000
Message-ID: <81016.c591572821@nixpkgs.nixlore.dev>
In-Reply-To: <81016@nixpkgs.nixlore.dev>
References: <81016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81016#issuecomment-591572821
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thefloweringash thanks, I've added a second commit to address the problem (luckily we already have LLVM 10 in Nixpkgs, though it was only [added very recently](https://github.com/NixOS/nixpkgs/pull/78482) which is why I had to do a rebase). My build is still running but I assume that it should be fine now.

Edit/Note: This also means that `chromiumDev` won't be available in `19.09` anymore. For `20.03` we'll have to backport LLVM 10 anyway (sooner or later).

**Update:** `chromiumDev` now fails during a Python script, I might be able to have a look during this weekend.

New error message:
```
python ../../third_party/blink/renderer/bindings/scripts/generate_bindings.py enumeration --web_idl_database gen/third_party/blink/renderer/bindings/web_idl_database.pickle --root_src_dir ../../ --root_gen_dir gen --output_core_reldir third_party/blink/renderer/bindings/core/v8/ --output_modules_reldir third_party/blink/renderer/bindings/modules/v8/
Traceback (most recent call last):
  File "../../third_party/blink/renderer/bindings/scripts/generate_bindings.py", line 75, in <module>
    main()
  File "../../third_party/blink/renderer/bindings/scripts/generate_bindings.py", line 71, in main
    dispatch_table[task](web_idl_database=web_idl_database)
  File "/build/chromium-82.0.4062.3/third_party/blink/renderer/bindings/scripts/bind_gen/enumeration.py", line 342, in generate_enumerations
    generate_enumeration(enumeration)
  File "/build/chromium-82.0.4062.3/third_party/blink/renderer/bindings/scripts/bind_gen/enumeration.py", line 336, in generate_enumeration
    write_code_node_to_file(header_node, path_manager.gen_path_to(header_path))
  File "/build/chromium-82.0.4062.3/third_party/blink/renderer/bindings/scripts/bind_gen/codegen_utils.py", line 153, in write_code_node_to_file
    format_result = style_format.auto_format(rendered_text, filename=filepath)
  File "/build/chromium-82.0.4062.3/third_party/blink/renderer/bindings/scripts/bind_gen/style_format.py", line 53, in auto_format
    return clang_format(contents, filename)
  File "/build/chromium-82.0.4062.3/third_party/blink/renderer/bindings/scripts/bind_gen/style_format.py", line 61, in clang_format
    return _invoke_format_command(command_line, filename, contents)
  File "/build/chromium-82.0.4062.3/third_party/blink/renderer/bindings/scripts/bind_gen/style_format.py", line 74, in _invoke_format_command
    command_line, stdin=subprocess.PIPE, stdout=subprocess.PIPE)
  File "/nix/store/bh447min7f6vqdw3x1iywr1vxyx4ix8y-python-2.7.17/lib/python2.7/subprocess.py", line 394, in __init__
    errread, errwrite)
  File "/nix/store/bh447min7f6vqdw3x1iywr1vxyx4ix8y-python-2.7.17/lib/python2.7/subprocess.py", line 1047, in _execute_child
    raise child_exception
OSError: [Errno 2] No such file or directory
```
strace:
```
execve("/tmp/nix-build-chromium-unwrapped-82.0.4062.3.drv-0/chromium-82.0.4062.3/buildtools/linux64/clang-format", ["/tmp/nix-build-chromium-unwrappe"..., "-assume-filename=/tmp/nix-build-"...], 0x7fff04ac2108 /* 104 vars */) = -1 ENOENT (No such file or directory)
```
I.e. `buildtools/linux64/clang-format` is missing (see `buildtools/clang_format/README.txt`). Normally the `clang-format` executable is fetched before the build (due to `buildtools/linux64/clang-format.sha1` this should at least be deterministic) but in Nixpkgs it might be better to use our `clang-format` instead (though this approach is most likely more fragile (breaks every time new executables are added and our version might diverge enough to be incompatible)).

**Update:** Fixed the second error in https://github.com/NixOS/nixpkgs/commit/02ca096a85eced0d653004ae95f7cc6d8597b13e (building and testing went fine, didn't notice any regressions).
