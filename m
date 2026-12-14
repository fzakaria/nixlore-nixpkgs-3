From: "4ry1337" <4ry1337@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jolt-physics
Date: Mon, 14 Dec 2026 20:39:04 +0000
Message-ID: <602478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602478
X-GitHub-Login: 4ry1337
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

1. Use nixpkgs unstable at revision `5845f98838c97f955775009bea141c8e442b692c` on aarch64-darwin.
2. Run `nix build nixpkgs#jolt-physics`.
3. The build stops at `Jolt/Compute/MTL/ComputeSystemMTL.mm`, line 74.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/357022925

### Relevant log output
```console
Jolt/Compute/MTL/ComputeSystemMTL.mm:74:111: error: use of undeclared identifier 'MTLPipelineOptionBindingInfo'; did you mean 'MTLPipelineOptionArgumentInfo'?
   74 |         id<MTLComputePipelineState> pipeline_state = [mDevice newComputePipelineStateWithFunction: function options: MTLPipelineOptionBindingInfo | MTLPipelineOptionBufferTypeInfo reflection: &reflection error: &error];
      |                                                                                                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |                                                                                                                      MTLPipelineOptionArgumentInfo
/nix/store/2zkz5kim8b8qg8f8ngl78mi9wkzbcklw-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h:242:5: note: 'MTLPipelineOptionArgumentInfo' declared here
1 error generated.
```
### Additional context

The package builds against `apple-sdk-14.4`. That SDK does not declare `MTLPipelineOptionBindingInfo`. A newer SDK, for example `apple-sdk_15`, can possibly fix the build. I did not test this change.

In my build log, `blender-5.3.1` fails with "1 dependency failed" after the `jolt-physics` failure. Thus `blender` also fails to build on my aarch64-darwin system.

#600629 updates `jolt-physics` to 5.7.0. The `nixpkgs-review` report in that pull request shows builds only for `x86_64-linux`.

I used an LLM (Claude) to find the cause and to write this report. I reviewed the text before I posted it.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.2.0, macOS 27.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/zrrajm037rvzwb40ng2dkaiwpz58z4sx-source`

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602478
