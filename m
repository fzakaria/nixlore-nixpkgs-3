From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Access system level option from profile level overlays
Date: Wed, 28 Aug 2019 16:04:39 +0000
Message-ID: <67636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67636
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Let's say i got a service.xserver.videoDrivers = [ nvidia ]; in my configuration.nix
it would be cool to access it from my ~/.config/nixpkgs/overlays.nix
so i could have things like
```
   blender = (super.blender.override {
     cudaSupport = if builtins.elem "nvidia" toplevel.xserver.videoDrivers then true else false;
   });
```
That can be used with nix-env -i or other commands.
because i got many computers which all use the same comon core but then also have imports specific to them, basically i use the same dotfiles for all my computers and have them load on top things that are specific to them.
and that would be cool to be able to do the same with my overlays (ex when using nix-env -iA")

A thing to note is that my `nixpkgs.overlays = import ./overlays;`
and my .config/nixpkgs/overlays contains `import ~/.config/nixos/overlays`
i use the same file both for system level and my profile
and i'd like to be able to have those options automatically enabled / disabled when doing a nix-env -i for ex

the only way i found to do that is to create a file in /etc and then import it in .config/nixpkgs/overlays

But maybe there is a more elegant way to do that and if there isn't it would be cool there is

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67636
