From: "aycanirican" <aycanirican@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Configure NixOS from EC2 user-data
Date: Wed, 09 Mar 2016 15:41:22 +0000
Message-ID: <7370.c194351688@nixpkgs.nixlore.dev>
In-Reply-To: <7370@nixpkgs.nixlore.dev>
References: <7370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7370#issuecomment-194351688
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we have network connectivity in postBoot. I got this in my log (in reverse order) and my user-data is not written to /etc/nix/configuration.nix

```
Mar 09 14:45:40 localhost stage-2-init: /nix/store/g9idnp7fzf06ir918wbhw6sz580i6gbw-nix-1.11.2/bin/nix-channel: unable to check ‘http://nixos.org/channels/nixos-unstable’
Mar 09 14:45:40 localhost stage-2-init: created 1 symlinks in user environment
Mar 09 14:45:40 localhost stage-2-init: attempting to fetch configuration from EC2 user data...
```
