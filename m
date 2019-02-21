From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Demo, RFC] Gentoo-like use-flags
Date: Thu, 21 Feb 2019 01:19:59 +0000
Message-ID: <56110.c465822492@nixpkgs.nixlore.dev>
In-Reply-To: <56110@nixpkgs.nixlore.dev>
References: <56110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56110#issuecomment-465822492
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How it should be used?

This infra is equivalent to "Global USE flags" of Gentoo, see https://gentoo.org/support/use-flags/. Local flags are going to be pretty easy to add after #50643, but before that it would need yet another `callPackage` which would take package name as a parameter.

In NixOS the above should be used similarly to

```nix
nixpkgs.config.use = {
  pulseaudio = false;
  systemd = false;
};
```

> Also, if "headless" use-flag is introduced, would it be possible to build "headless" world by Hydra?

Yes, with some more infra similar to that was discussed in #29135. I.e. I imagine another copy of `pkgs` as `pkgs.pkgsHeadless` with `headless` use-flag set by default.

> most popular (in your opinion) useflags

See the above link to Gentoo's page. Things like `headless`, `pulseaudio`, `systemd`, `pam` and `static` are popular.
