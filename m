From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk: search immodules.cache in $NIX_PROFILE
Date: Sat, 16 Apr 2016 08:52:49 +0000
Message-ID: <14568.c210775662@nixpkgs.nixlore.dev>
In-Reply-To: <14568@nixpkgs.nixlore.dev>
References: <14568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14568#issuecomment-210775662
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> $GTK3_IM_MODULE_FILE was problematic, so it was abandoned in favor of the NIX_PROFILES. (details are in the second point of Problems with Nix in the issue description or the previous PR #14417)

Could you quote the portion you're referring to?

> Are you using NixOS or Nix only? I find that NIX_PROFILES being not set for root quite surprising. My understanding was that nixos-rebuild has to be run as root and so it will generate NIX_PROFILES for root too, but I might be wrong.

NixOS. `sudo` clears the existing environment variables, and because I'm not starting bash as a login shell, that environment variable does not get set. As opposed to:

```
$ sudo bash -i -c "echo \$NIX_PROFILES"
/run/current-system/sw /nix/var/nix/profiles/default /root/.nix-profile
```
