From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ati_unfree: /etc/ati/amdpcsdb cannot be created or modified
Date: Mon, 23 Mar 2015 18:23:47 +0000
Message-ID: <6954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6954
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unfree ATI driver maintains a configuration file that is used to store settings for the graphic card. The file in question is `/etc/ati/amdpcsdb`. The problem is, the nix package for the unfree ATI driver symlinks the whole `.../etc/ati` directory from the nix store to the `/etc` directory, i.e. `/etc/ati/amdpcsdb` cannot be created or modified. One possible solution would be to generate the file from Nix configuration options, but if you take a look at its template file `/etc/ati/amdpcsdb.default`, you really don't want to do that. The way `amdpcsdb` can be created and modified is with the tool `amdcccle` that is included in the package.

So my suggestion is to copy the whole `/ati` configuration directory to `/etc` such that `amdcccle` can  apply modifications to this file. I know, this is not the Nix way to do things, but if you have a better idea, I'm happy to hear it. @MarcWeber, @offlinehacker, @geerds, what do you suggest?

Best,
Sven

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6954
