From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesa: restore OpenCL support.
Date: Sun, 04 Apr 2021 13:24:06 +0000
Message-ID: <82729.c813032452@nixpkgs.nixlore.dev>
In-Reply-To: <82729@nixpkgs.nixlore.dev>
References: <82729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82729#issuecomment-813032452
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also used this workaround, since may last year and noticed now that it does not work anymore.

My config.: https://codeberg.org/davidak/nixos-config/src/commit/3d15f77fbe04177c546c0a15026ec1f3240d50ac/modules/amd/default.nix

I don't see any OpenCL device:

```
[davidak@gaming:~/code/nixpkgs]$ nix run nixpkgs.clinfo -c clinfo
Number of platforms                               0
```

- system: `"x86_64-linux"`
- host os: `Linux 5.11.2, NixOS, 21.05pre274338.102eb68ceec (Okapi)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.3.10`
- channels(root): `"home-manager-20.09, nixos-21.05pre279456.04a2b269d89, nixos-hardware, nixos-unstable-21.05pre279456.04a2b269d89"`
- nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maybe this needs an update?
