From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix should handle missing cache.nixos.org files
Date: Tue, 19 Jul 2016 18:33:33 +0000
Message-ID: <17115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17115
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `nixos-rebuild switch` is running (or just plain nix) in the context of a stable release, at some point it might say that some files hosted on `cache.nixos.org` are not available (which at some point they probably were). 

When this situation is detected, what should happen is that instead of just failing, it should get the latest updates (`nix-channel --update`), and try again if there are indeed new updates by default. There could be a flag disabling this behaviour again.  

The current "system" as such is designed to fail in the case that someone is creating a new release (and presumably has already deleted "old" generated files). I am not sure whether there is also no way for race conditions to occur otherwise, but that's a server-side management issue.

I am well aware of the `--upgrade` flag.

This is on some Wiki.

```
An error occurs while fetching sources from an url, how do I fix it?
First try to update the local nixpkgs expressions with nix-channel --update (these describe where to download sources from and how to build them). Try your build again and the url might have already been correctly updated for the package in question. You can also subscribe the unstable channel (which includes the most up-to-date expressions) with nix-channel --add http://nixos.org/channels/nixpkgs-unstable, update and try the build again.
If that fails you can update the url in the nix expression yourself. Navigate to your channel's expressions and find the package in one of the subdirectories. Edit the respective default.nix file by altering the url and sha256. You can use nix-prefetch-url url to get the SHA-256 hash of source distributions. If the shell complains that you do not have write privileges for the file system, you will have to enable them.
```

I don't see the point of having systematic errors documented and then "solved" by a human (i.e. system administrator); it's just wasting time.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17115
