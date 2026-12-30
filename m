From: "sberz" <sberz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: scopehal-apps
Date: Wed, 30 Dec 2026 12:45:42 +0000
Message-ID: <609414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609414
X-GitHub-Login: sberz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

`nix build nixpkgs#scopehal-apps` on darwin

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/358362218

### Relevant log output

```console
> [ 89%] Building CXX object src/ngscopeclient/CMakeFiles/ngscopeclient.dir/__/imgui-node-editor/imgui_canvas.cpp.o
       > warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
       > warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
       > warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
       > warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
       > warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
       > warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
       > warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
       > warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
       > warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
       > warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
       > warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
       > warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
       > /nix/var/nix/builds/nix-66568-157907748/source/src/imgui/backends/imgui_impl_vulkan.cpp:161:13: error: variable 'g_FunctionsLoaded' set but not used [-Werror,-Wunused-but-set-global]
       >   161 | static bool g_FunctionsLoaded = true;
       >       |             ^
       > 1 error generated.
       > [ 89%] Building CXX object src/ngscopeclient/CMakeFiles/ngscopeclient.dir/__/imgui-node-editor/crude_json.cpp.o
       > make[2]: *** [src/ngscopeclient/CMakeFiles/ngscopeclient.dir/build.make:192: src/ngscopeclient/CMakeFiles/ngscopeclient.dir/__/imgui/backends/imgui_impl_vulkan.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > warning: Skipping impure flag -mtune=native because NIX_ENFORCE_NO_NATIVE is set
       > [ 89%] Linking CXX executable curvetrace
       > [ 89%] Built target curvetrace
       > make[1]: *** [CMakeFiles/Makefile2:627: src/ngscopeclient/CMakeFiles/ngscopeclient.dir/all] Error 2
       > make: *** [Makefile:156: all] Error 2
```

### Additional context

Only happens on `aarch64-darwin`

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.3.0, macOS 27.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.6+1`
 - nixpkgs: `/nix/store/7qlsxddx1b5548qpv21m0g6x9kb42jyk-source`


### Notify maintainers

@bgamari @karstx

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/609414
