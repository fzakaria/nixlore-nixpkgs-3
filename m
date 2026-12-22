From: "crawford" <crawford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: immich-machine-learning: OpenVINO increases memory usage on aarch64
Date: Tue, 22 Dec 2026 03:59:32 +0000
Message-ID: <605843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605843
X-GitHub-Login: crawford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222035932.1gCQgh7xZcmw5y7dISGSA75CfcGBwPJ5Xr2H7YUeZZU@z>

### Nixpkgs version

- Stable (26.11)

### Describe the bug

On a Raspberry Pi 4, `immich-machine-learning` selects `OpenVINOExecutionProvider` ahead of `CPUExecutionProvider`, even though there is no Intel hardware. This seems to be because `onnxruntime` is built with OpenVINO support on all Linux platforms, including aarch64. Immich prefers it over the plain CPU provider, so it gets used on a Raspberry Pi, where it uses much more memory without (seemingly) any benefit.

### Steps to reproduce

1. Enable `services.immich` on aarch64-linux.
2. Run some of the ML jobs (e.g. OCR, Facial Recognition, Smart Search).
3. Check the logs for `OpenVINOExecutionProvider` and observe the service's memory usage.

### Expected behaviour

Immich should just prefer `CPUExecutionProvider` on aarch64.

### Additional context

#### Measurements

Here's the (fairly unscientific) memory measurements I happened to record. This was on a Raspberry Pi 4 with 4 GiB of RAM and zram enabled (100% of the size of RAM). I only recorded swap usage, since RAM was typically maxed out, though I'm pretty sure in that second measurement it was not (further bolstering the result).

| Provider | Active Jobs                          | Immich ML | System   |
|----------|--------------------------------------|-----------|----------|
| OpenVINO | Smart Search, Face Detection         | 1447 MiB  | 2883 MiB |
| CPU      | Smart Search, Face Detection and OCR | 58 MiB    | 714 MiB  |

#### Workaround

```nix
nixpkgs.overlays = [
  (final: prev: {
    immich = prev.immich // {
      machine-learning = prev.immich.machine-learning.overrideAttrs (old: {
        postPatch = (old.postPatch or "") + ''
          sed -i '/"OpenVINOExecutionProvider",/d' immich_ml/models/constants.py
        '';
        doInstallCheck = false;
        dontUsePythonImportsCheck = true;
      });
    };
  })
];
```

#### AI Disclosure

Opus 4.6 found this issue and suggested the workaround, with supervision by me.

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.66, NixOS, 26.11 (Zokor), 26.11.1344.c8885d2a398f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.11, nixos-hardware"`
 - nixpkgs: `/nix/store/36qnps4w5hda2ygvfj3dira6z43yrbd7-nixos-26.11/nixos`

### Notify maintainers

@diogotcorreia
@dotlambda
@jvanbruegge
@Scrumplex
@titaniumtown

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/605843
