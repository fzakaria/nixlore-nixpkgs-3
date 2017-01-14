From: "chairmank" <chairmank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.profile` never gets called
Date: Sat, 14 Jan 2017 03:54:36 +0000
Message-ID: <5200.c272599627@nixpkgs.nixlore.dev>
In-Reply-To: <5200@nixpkgs.nixlore.dev>
References: <5200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-272599627
X-GitHub-Login: chairmank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed that the behavior is the same in a recent version of NixOS (maybe not bleeding edge, but the latest release in the 16.09 series). And the code looks the same: 

https://github.com/NixOS/nixpkgs/blob/7c7e88b45e137d2f0458bae167ede9d5fe551df2/nixos/modules/programs/bash/bash.nix

I think that it would be good to change the `environment.etc."profile".text` value to include something like

```
        # Read per-user modifications.
        if test -f "$HOME/.profile"; then
          . "$HOME/.profile"
        fi
```

after the lines that source `/etc/profile.local`.
