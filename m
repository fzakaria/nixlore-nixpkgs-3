From: "gmarmstrong" <gmarmstrong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blueman-applet missing icons
Date: Wed, 04 Dec 2019 15:32:57 +0000
Message-ID: <44548.c561697729@nixpkgs.nixlore.dev>
In-Reply-To: <44548@nixpkgs.nixlore.dev>
References: <44548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44548#issuecomment-561697729
X-GitHub-Login: gmarmstrong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `gnome3.adwaita-icon-theme` to the `bulidInputs` for blueman fixed this for me. This might need to be tweaked a bit for configuration.nix, but I put this in my home.nix (for home-manager):

```nix
{ nixpkgs.overlays = [
  (self: super: {
    blueman = super.blueman.overrideAttrs (oldAttrs: {
      buildInputs = oldAttrs.buildInputs ++ [ self.gnome3.adwaita-icon-theme ];
    });
  })];
}
```
