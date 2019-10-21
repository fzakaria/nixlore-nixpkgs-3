From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightlocker: broken on second lock activation with systemd 243
Date: Mon, 21 Oct 2019 13:26:08 +0000
Message-ID: <69399.c544513497@nixpkgs.nixlore.dev>
In-Reply-To: <69399@nixpkgs.nixlore.dev>
References: <69399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69399#issuecomment-544513497
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A PR in systemd has been produced
* https://github.com/systemd/systemd/pull/13811

In particular https://github.com/systemd/systemd/pull/13811/commits/8cc64c2a3640121745fdfaccc6eae896ac25a911 is meant to fix this.

@Mic92 If these commits get merged can we backport them to our fork?

**Edit:** seems to have done the trick. For any observers of the issue you can use the following nixos config to use it right away.
```
systemd.package = pkgs.systemd.overrideAttrs (old: {
  patches = [
    (pkgs.fetchpatch {
      url = "https://patch-diff.githubusercontent.com/raw/systemd/systemd/pull/13811.patch";
      sha256 = "02r30ly9l1hck5y3n6vy24m3dfq15ssbm262wrfc3d8gazcb9bg8";
    })
  ];
});
```
