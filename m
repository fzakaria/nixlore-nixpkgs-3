From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pinning nixpkgs in configuration.nix?
Date: Fri, 07 Jun 2019 16:49:48 +0000
Message-ID: <62832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62832
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Edit by @nh2:** I turned this into an issue to track missing manual documentation, with acceptance criteria for closing in https://github.com/NixOS/nixpkgs/issues/62832#issuecomment-864176161

---

## Issue description

I searched for information on how to pin system-wide nixpkgs in configuration.nix, but I couldn't find. I found a lot of information on how to pin nixpkgs for nix-shell or nix-build though. I'm probably just missing something obvious because I'm expecting this to be something very trivial..

The point is that I want to specify nixpkgs commit in `configuration.nix` because the configuration is quite tightly tied to nixpkgs version. For instance, module options might change, packages might be removed/added/renamed. Also, for easier reproducability, it'd be great if `configuration.nix` contained all the relevant information so that when passing the file to someone, I don't need to also specify the nixpkgs version and the receiver doesn't have to figure out how to get that nixpkgs version. They would just put the file in place and run `nixos-rebuild switch`, and that's it.

I tried:

```
  nix.nixPath = [
    "nixpkgs=https://github.com/NixOS/nixpkgs/archive/4ab1c14714fc97a27655f3a6877386da3cb237bc.tar.gz"
    "nixos-config=/etc/nixos/configuration.nix"
  ];
```

But this has two shortcomings:

- There's no hash for verifyingthe content of the URL. I guess this could be easily solved by using `builtins.fetchTarball`, so no real problem here.
- More importantly, when I modify nixpkgs version, I need to run `nixos-rebuild switch` twice for it to take effect. The first call updates my system wide nixpkgs and the second call updates my system with this new nixpkgs. As far as I understand, this is a bit problematic:
  - First, what if `configuration.nix` isn't compatible with the nixpkgs version that is currently active in the system? Then the build fails and one cannot upgrade the system by just calling `nixos-rebuild switch` although `configuration.nix` would build just fine with the nixpkgs it specifies itself.
  - Second, IIUC, `nixos-rebuild boot` or `nixos-rebuild build` wouldn't use nixpkgs specified in `configuration.nix` but what is currently active in the system.

So what is the correct way of specifying nixpkgs commit in `configuration.nix`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62832
