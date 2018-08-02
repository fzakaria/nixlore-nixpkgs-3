From: "ninjarai4" <ninjarai4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using nerd-fonts to patch arbitrary fonts
Date: Thu, 02 Aug 2018 00:22:06 +0000
Message-ID: <44329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44329
X-GitHub-Login: ninjarai4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing nerd-fonts derivation currently just installs a few predetermined patched fonts, but the nerd-fonts project is also able to patch any font that you supply it. This functionality is missing in nixpkgs currently.

It would be nice if we had the ability to apply a function to an existing derivation and return a derivation with all of the fonts patched by nerd-fonts.

So for example your fonts.fonts could look like `with pkgs; [dejavu-fonts emojione (nerd-fontify my-iosevka-with-custom-build-options)]`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44329
