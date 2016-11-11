From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide correct instructions how to upgrade Nix without nixpkgs.
Date: Fri, 11 Nov 2016 00:08:12 +0000
Message-ID: <17631.c259845400@nixpkgs.nixlore.dev>
In-Reply-To: <17631@nixpkgs.nixlore.dev>
References: <17631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17631#issuecomment-259845400
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the current proposal will work on NixOS, because you can get into problems where the nix-daemon is running a too old version and just using a newer nix evaluator doesn't help. How about something more along these lines:

```
This version of Nixpkgs requires Nix >= ${requiredVersion}, please upgrade:

   - If you are running NixOS, use `nixos-rebuild' to upgrade your system.

   - If you installed Nix using the install script (https://nixos.org/nix/install),
     it is safe to upgrade by running it again:

        curl https://nixos.org/nix/install | sh
```
