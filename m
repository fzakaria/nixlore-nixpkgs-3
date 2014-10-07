From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fontconfig: update 2.10.2 -> 2.11.1
Date: Tue, 07 Oct 2014 10:34:33 +0000
Message-ID: <4410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4410
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference: #2050 
- Retained fontconfig_210
- Search for configs under `/etc/fonts/2.11`
- Use `$fontconfig/etc/fonts.conf` instead of `/etc/fonts/fonts.conf`
- Move nix profile share/fonts and lib/X11/fonts from nixos to `makeFontsConf`. This allows applications using `makeFontsConf`, nixos and non-nixos to find fonts in the nix profile in all cases.

**Nixos**
- `/etc/fonts/2.11/conf.d/00-nixos.conf` is being created with options plus &lt;dir&gt; for each font.
- For backward-compatibility `/etc/fonts/fonts.conf` is created for fontconfig 2.10.

**Non-nixos**
- Applications with fontconfig 2.10 keeps working as they read the system `/etc/fonts/fonts.conf`.
- Applications with fontconfig 2.11 will have no fonts. Either install some font with nix-env or set `FONTCONFIG_FILE=/etc/fonts/fonts.conf`

**Tested**
- NixOS vm with fontconfig 2.11 by default. Was able to run an app with fontconfig 2.10 without any font problem.
- Non-nixos, just needed to install a random font with nix-env. Also works by setting `FONTCONFIG_FILE=/etc/fonts/fonts.conf`

**Untested**

Whether apps with custom `makeFontsConf` work properly. I see no reason for which they shouldn't.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4410
base-commit: f9fddf1e78e48f1810a1ac60431adc17ffc62700
