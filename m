From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install polybar with i3 support using `--arg i3Support`
Date: Wed, 04 Mar 2020 17:20:04 +0000
Message-ID: <61724.c594676953@nixpkgs.nixlore.dev>
In-Reply-To: <61724@nixpkgs.nixlore.dev>
References: <61724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61724#issuecomment-594676953
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for reference, if you're using NixOS's `configuration.nix` (like I was, while searching for solution), you can install polybar with i3 support using:
```nix
{ pkgs, ... }: {
  environment.systemPackages = with pkgs;
    let
      polybar = pkgs.polybar.override {
        i3Support = true;
      };
    in
      [
        polybar
        # the rest of your packages
      ];
}
```
Using overlays also works, although I think it's a bit more complicated.
