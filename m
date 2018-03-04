From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure-info broken on nixos-rebuild
Date: Sun, 04 Mar 2018 22:14:47 +0000
Message-ID: <36268.c370269274@nixpkgs.nixlore.dev>
In-Reply-To: <36268@nixpkgs.nixlore.dev>
References: <36268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36268#issuecomment-370269274
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, I've just been able to work around the `nixos-rebuild` blocker by following this procedure:

1. `sudo sudo nix-channel --rollback` to get my nixos channel back to something I can `nixos-rebuild --switch` to
2. add `nix.package = pkgs.nixUnstable` in my `configuration.nix`
3. `sudo nixos-rebuild --switch`, so the system nix is now a pre-release version of nix 2.0
4. remove the `nix.package = pkgs.nixUnstable` from `configuration.nix` again
5. `sudo nixos-rebuild --switch --upgrade` to update channel and install the stable released nix 2.0
