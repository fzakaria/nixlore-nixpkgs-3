From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion after updating to 17.03
Date: Sun, 02 Jul 2017 05:50:45 +0000
Message-ID: <24170.c312472606@nixpkgs.nixlore.dev>
In-Reply-To: <24170@nixpkgs.nixlore.dev>
References: <24170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24170#issuecomment-312472606
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing this issue after #24610, but now you have to import from `nixpkgs/lib/systems/platforms.nix` instead.

For future humans, the workaround now looks like this:
```
nixpkgs.config.platform = (import <nixpkgs/pkgs/top-level/platforms.nix>).raspberrypi2;
```
