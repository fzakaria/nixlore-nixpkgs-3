From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to set 'allowUnfree = true;'
Date: Tue, 17 Jun 2014 19:36:39 +0000
Message-ID: <2998.c46354618@nixpkgs.nixlore.dev>
In-Reply-To: <2998@nixpkgs.nixlore.dev>
References: <2998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2998#issuecomment-46354618
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following works for me:
```
nix-env -f '<nixpkgs>' -iA pkgs.skype --arg '{ allowUnfree = true; }'
```
Alternatively, putting `{ allowUnfree = true; }` into `$HOME/.nixpkgs/config.nix` should also work.
