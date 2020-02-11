From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages_hardened: add variant with 32-bit emulation?
Date: Tue, 11 Feb 2020 05:48:23 +0000
Message-ID: <79798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79798
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the hardened NixOS profile and kernel, but also Wine/Steam/etc.; currently I have to build my own x86-64 kernels with 32-bit support like so:

```nix
{
  boot.kernelPackages =
    pkgs.linuxPackagesFor (pkgs.linuxPackages_latest_hardened.kernel.override {
      features.ia32Emulation = true;
      structuredExtraConfig = { IA32_EMULATION = { tristate = "y"; }; };
    });
}
```

It would save me a lot of time if Hydra built this instead, and I can imagine there's probably a fair number of other people who would be interested in using it. Of course, this change increases the attack surface, but multilib is ubiquitous enough that I think for many people it's worth the tradeoff; beforehand I just used a vanilla kernel.

If there's any interest in this and it wouldn't be a problem to have Hydra build another kernel, I'm happy to submit a PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79798
