From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tilix: 1.8.5 -> 1.8.9
Date: Tue, 08 Jan 2019 20:12:45 +0000
Message-ID: <53532.c452435640@nixpkgs.nixlore.dev>
In-Reply-To: <53532@nixpkgs.nixlore.dev>
References: <53532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53532#issuecomment-452435640
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm I guess it really must be broken judging from the build failure

```
tilix@exe/source_gx_i18n_l10n.d.o: In function `_D2gx4i18n4l10n1_FAyaZQe':
../source/gx/i18n/l10n.d:(.text._D2gx4i18n4l10n1_FAyaZQe[_D2gx4i18n4l10n1_FAyaZQe]+0x42): undefined reference to `_D4glib3StrQe9toStringzFNaAyaZPa'
../source/gx/i18n/l10n.d:(.text._D2gx4i18n4l10n1_FAyaZQe[_D2gx4i18n4l10n1_FAyaZQe]+0x56): undefined reference to `_D4glib3StrQe9toStringzFNaAyaZPa'
../source/gx/i18n/l10n.d:(.text._D2gx4i18n4l10n1_FAyaZQe[_D2gx4i18n4l10n1_FAyaZQe]+0x64): undefined reference to `c_g_dgettext'
../source/gx/i18n/l10n.d:(.text._D2gx4i18n4l10n1_FAyaZQe[_D2gx4i18n4l10n1_FAyaZQe]+0x71): undefined reference to `_D4glib3StrQe8toStringFNaPxamZAya'
tilix@exe/source_gx_i18n_l10n.d.o: In function `_D2gx4i18n4l10n2C_FAyaQdZQg':
../source/gx/i18n/l10n.d:(.text._D2gx4i18n4l10n2C_FAyaQdZQg[_D2gx4i18n4l10n2C_FAyaQdZQg]+0x5a): undefined reference to `_D4glib3StrQe9toStringzFNaAyaZPa'
../source/gx/i18n/l10n.d:(.text._D2gx4i18n4l10n2C_FAyaQdZQg[_D2gx4i18n4l10n2C_FAyaQdZQg]+0x6e): undefined reference to `_D4glib3StrQe9toStringzFNaAyaZPa'
../source/gx/i18n/l10n.d:(.text._D2gx4i18n4l10n2C_FAyaQdZQg[_D2gx4i18n4l10n2C_FAyaQdZQg]+0x82): undefined reference to `_D4glib3StrQe9toStringzFNaAyaZPa'
../source/gx/i18n/l10n.d:(.text._D2gx4i18n4l10n2C_FAyaQdZQg[_D2gx4i18n4l10n2C_FAyaQdZQg]+0x94): undefined reference to `c_g_dpgettext2'
../source/gx/i18n/l10n.d:(.text._D2gx4i18n4l10n2C_FAyaQdZQg[_D2gx4i18n4l10n2C_FAyaQdZQg]+0xa1): undefined reference to `_D4glib3StrQe8toStringFNaPxamZAya'
collect2: error: ld returned 1 exit status
Error: linker exited with status 1
ninja: build stopped: subcommand failed.
builder for '/nix/store/07ngw7s8bqlm6vgm5z1fhfsrdw0v70m8-tilix-1.8.9.drv' failed with exit code 1
error: build of '/nix/store/07ngw7s8bqlm6vgm5z1fhfsrdw0v70m8-tilix-1.8.9.drv' failed
```
