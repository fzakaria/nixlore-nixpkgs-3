From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: siji font is installed but not available
Date: Fri, 19 Apr 2019 00:13:51 +0000
Message-ID: <59847.c484729184@nixpkgs.nixlore.dev>
In-Reply-To: <59847@nixpkgs.nixlore.dev>
References: <59847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59847#issuecomment-484729184
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm. When running `nixos-rebuild` with `siji` installed the log shows this:
```
/nix/store/jiihakhvhd0nqbslk59h3j5ib0948bfm-siji-2016-05-13: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/jiihakhvhd0nqbslk59h3j5ib0948bfm-siji-2016-05-13/share: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/jiihakhvhd0nqbslk59h3j5ib0948bfm-siji-2016-05-13/share/fonts: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/jiihakhvhd0nqbslk59h3j5ib0948bfm-siji-2016-05-13/share/fonts/pcf: caching, new cache contents: 0 fonts, 0 dirs
/nix/store/c3ln5nlqc6adja44ka8vrrz3g645pv1f-font-bh-lucidatypewriter-100dpi-1.0.3: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/c3ln5nlqc6adja44ka8vrrz3g645pv1f-font-bh-lucidatypewriter-100dpi-1.0.3/lib: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/c3ln5nlqc6adja44ka8vrrz3g645pv1f-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/c3ln5nlqc6adja44ka8vrrz3g645pv1f-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts: caching, new cache contents: 0 fonts, 1 dirs
/nix/store/c3ln5nlqc6adja44ka8vrrz3g645pv1f-font-bh-lucidatypewriter-100dpi-1.0.3/lib/X11/fonts/100dpi: caching, new cache contents: 28 fonts, 0 dirs
```

fontconfig sees the directory but not the file inside. See lucida below for how it should look like: `28 fonts`.
Lucida is recognized later on by `fc-list`. The difference between both fonts, that I can see and think is relevant is that lucida is gzipped. I'm not sure if that is what breaks things.
