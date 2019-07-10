From: "cx405" <cx405@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot change UI language in firefox and thunderbird
Date: Wed, 10 Jul 2019 04:52:47 +0000
Message-ID: <30962.c509907070@nixpkgs.nixlore.dev>
In-Reply-To: <30962@nixpkgs.nixlore.dev>
References: <30962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30962#issuecomment-509907070
X-GitHub-Login: cx405
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This line is the problem in [default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox-bin/default.nix):  
```
systemLocale = config.i18n.defaultLocale or "en-US";
...
source = stdenv.lib.findFirst (sourceMatches systemLocale) defaultSource sources;

```
while [beta_sources.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix) lists:
`locale = "ru";` and systemLocale is never "ru" in this example, but "ru_RU.UTF-8". So it always fallbacks to en_US.

This is not only "firefox-bin", but also "firefox-wrapper" / "firefox-esr".
