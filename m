From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: document how to install dictionaries
Date: Wed, 19 Aug 2026 08:16:29 +0000
Message-ID: <71278.c5339403013@nixpkgs.nixlore.dev>
In-Reply-To: <71278@nixpkgs.nixlore.dev>
References: <71278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71278#issuecomment-5339403013
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now, adding details to this issue could be a way to kickstart this.

# Legend

- ⭐ Doesn't need per-app configuration; detects and uses Aspell **and** Hunspell dictionaries installed on the system.
- 👍 Doesn't need per-app configuration; detects and uses either Aspell **or** Hunspell dictionaries installed on the system.
- 😐 Can be configured using NixOS/Home Manager options.
- 😢 Can't be configured easily using existing NixOS/Home Manager options.
- 🐛 Buggy, should be fixed upstream.

# Applications

- Chromium: [Install & configure Chromium-specific packages manually or with Home Manager.](https://gitlab.com/engmark/root/-/blob/92f2abcaedd7b6a86aa235c4c686a9a4d0f2c931/modules/home-manager/gui.nix#L102-107) Does not detect Aspell or Hunspell dictionaries installed system-wide. 😐
- Firefox: [Install extensions manually or using Home Manager.](https://gitlab.com/engmark/root/-/blob/92f2abcaedd7b6a86aa235c4c686a9a4d0f2c931/modules/home-manager/firefox.nix#L15) Does not detect Aspell or Hunspell dictionaries installed system-wide. 😐
- LibreOffice: TBD
- Obsidian: Install extensions manually within the app. 😢
- OnlyOffice: TBD
- Scribus: Seems to be completely broken. It reports 'Dictionary files not found for language: "en_NZ"', despite the document language being "German (Swiss)". Silently fails. Probably needs reporting upstream. 🐛
- Thunderbird: [Install extensions manually or using Home Manager.](https://gitlab.com/engmark/root/-/blob/92f2abcaedd7b6a86aa235c4c686a9a4d0f2c931/modules/home-manager/thunderbird.nix#L7-30) Does not detect Aspell or Hunspell dictionaries installed system-wide. 😐

Please correct/expand this with anything you know about the situation. If you know it's possible to configure some app using NixOS/Home Manager options, please link to an example for reference.
