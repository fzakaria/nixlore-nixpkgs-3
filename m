From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incredibly ugly font rendering in NixOS when anti-aliasing is disabled
Date: Tue, 27 Apr 2021 18:18:44 +0000
Message-ID: <30085.c827815635@nixpkgs.nixlore.dev>
In-Reply-To: <30085@nixpkgs.nixlore.dev>
References: <30085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30085#issuecomment-827815635
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing something very similar now, with antialiasing _enabled_:

![Screenshot Capture - 2021-04-27 - 13-54-06](https://user-images.githubusercontent.com/1432730/116291433-90a07300-a762-11eb-8c07-b509c96925ea.png)

This sometimes happens in Github text areas too, and in those cases it sometimes disappears if I resize the text area widget.  The screenshot is of google-chrome-stable displaying [chapter 7 of the nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#chap-meta) on nixos version `21.05pre284548.1fe6ed37fd9 (Okapi)`.  I can reproduce this in chromium and ungoogled-chromium, but not in firefox.  The font being rendered here is Fira Mono (edit: _not_ Fira Code), according to the chrome dev tools.

Here is my entire nixos fonts config: https://github.com/benley/dotfiles/blob/86b49e7da826787f8c2141660e35fbd0f863d7bc/machines/imports/fonts.nix (note the snippet in `local-fontconfig.conf`, but I don't think it should be affecting this scenario as there are no emoji glyphs)
