From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to add local modifications to firejail profiles without modifying the derivation
Date: Sat, 18 Jul 2020 21:31:19 +0000
Message-ID: <39757.c660545362@nixpkgs.nixlore.dev>
In-Reply-To: <39757@nixpkgs.nixlore.dev>
References: <39757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39757#issuecomment-660545362
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this still the case? Maybe it depends on profile? If I inspect `/nix/store/r766faki9abhsgx18ylrmqkh5ljxk512-firejail-0.9.62/etc/firejail/telegram-desktop.profile` I see no hard-coded path to `/nix/store`, just relative paths plus reference to `/etc/firejail/telegram.local`. The version of firejail on my system (20.03) is 0.9.62.

I am able to declaratively override things by doing something like:

```nix
  # Further restrict Telegram in Firejail
  environment.etc."firejail/telegram.local".text = ''
    whitelist ''${HOME}/Downloads
    whitelist ''${HOME}/Desktop
    whitelist ''${HOME}/.TelegramDesktop
    whitelist ''${HOME}/.local/share/TelegramDesktop
  '';

```
