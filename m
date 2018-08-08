From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: warning: name collision in input Nix expressions, skipping ~/.nix-defexpr/channels_root/nixpkgs'
Date: Wed, 08 Aug 2018 13:44:36 +0000
Message-ID: <44721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44721
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix-env -u
warning: name collision in input Nix expressions, skipping ~/.nix-defexpr/channels_root/nixpkgs'
```

I added a wrong channel name using nix-channel --add xyz and then deleted it and now nix seems to be broken when I try to upgrade.

The thing I wanted to do is add unstable channel.
I used `nix-channel --add https://nixos.org/channels/nixpkgs-unstable` after I discovered the correct channel name and now my `~/.nix-channels` only contains this one URL. The nix Manuel states `(Subscribing really just means that the URL is added to the file ~/.nix-channels, where it is read by subsequent calls to nix-channel --update.) You can “unsubscribe” using nix-channel --remove:` so there seems to be some hidden magic that now broke nix ??!

```
> cat .nix-channels 
https://nixos.org/channels/nixpkgs-unstable nixpkgs
```

further:
I found it **very** strange that nix created **dozens of users on install without asking me** for any confirmation and I still have next to no idea what they do.


Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels: `"nixpkgs"`
 - channels(root): `"nixpkgs-18.09pre147700.03e47c388ac"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

thanks for help/ explanation
I like the concept of nix !

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44721
