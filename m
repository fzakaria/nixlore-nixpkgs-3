From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hwdb fails to build during nixos-rebuild on 17.09 channel
Date: Fri, 23 Feb 2018 16:29:48 +0000
Message-ID: <35020.c368060658@nixpkgs.nixlore.dev>
In-Reply-To: <35020@nixpkgs.nixlore.dev>
References: <35020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35020#issuecomment-368060658
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's suspicious, and it doesn't happen for me on that commit.  I'm getting a different derivation hash, probably because of some different options, but none of these should result into the error, IMHO.  I suspect FS corruption.

In your place I'd try 
```
nix-store --verify-path /nix/store/4lczhf3yxjrgankyky6ydiq7wvwsaax6-systemd-234
```
or maybe on the whole nix store
```
nix-store --verify --check-contents
```
