From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Sun, 21 Jan 2018 11:39:48 +0000
Message-ID: <34084.c359242021@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-359242021
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. This one be a pickle to package – the package relies on quite a few imperative changes.

I can see several issues with that expression:

1. The `src` URL ins not version specific, it will break in the future. Maybe the source code could be used https://chromium.googlesource.com/chromium/chromium/+/trunk/remoting
2. The `fetchgit` is missing `rev` and `sha256` attributes.
3. The crd file will not work with declarative users, you will need a NixOS module.
4. Also the policy files will not be picked up, see [this module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/desktops/gnome3/chrome-gnome-shell.nix), for example.
5. `$out/usr/` should be just `$out/`.
6. `patchShebangs` should not be necessary, it is run automatically in `fixupOutputHooks`.
7. Finally, `patchelf` can only work on one file at a time. You need to loop over the files to fix the issue you are having.
