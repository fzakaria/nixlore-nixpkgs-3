From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation returns a derivation without .override capability
Date: Wed, 10 Sep 2014 20:33:09 +0000
Message-ID: <4017.c55178458@nixpkgs.nixlore.dev>
In-Reply-To: <4017@nixpkgs.nixlore.dev>
References: <4017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4017#issuecomment-55178458
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is what I want:

```
overrideDerivation2 = drv: f:
  makeOverridable (args: overrideDerivation (drv.override args) f) { };
```

```
nix-repl> pkgs.qemu
«derivation /nix/store/l3l79csmn6gcpz1fzbjqnlkvxmizfcr9-qemu-2.0.0.drv»
nix-repl> (lib.overrideDerivation2 pkgs.qemu (attrs: {})).override {}
«derivation /nix/store/l3l79csmn6gcpz1fzbjqnlkvxmizfcr9-qemu-2.0.0.drv»
```

And that overrideDerivation2 becomes the new overrideDerivation.
