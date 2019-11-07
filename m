From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-esr v52: build on Hydra
Date: Thu, 07 Nov 2019 13:05:10 +0000
Message-ID: <72969.c551070650@nixpkgs.nixlore.dev>
In-Reply-To: <72969@nixpkgs.nixlore.dev>
References: <72969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72969#issuecomment-551070650
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c you made me think about actually using binary firefox release.
```
  ff_java2 = with (import <nixpkgs> {
    config = {
      allowUnfree = true;
      firefox = {
        icedtea = true;
      };
    };
  });
    wrapFirefox (firefox-bin-unwrapped.override {
      generated = {
        version = "52.9.0esr";
        sources = [
          { url = "http://ftp.mozilla.org/pub/firefox/releases/52.9.0esr/linux-x86_64/en-US/firefox-52.9.0esr.tar.bz2";
            locale = "en-US";
            arch = "linux-x86_64";
            sha512 = "1a2kij2i99m4aphdnhi7k5i52wa3lfxsfwchdqmvl19mc31ihcb7wpx19l4nxnnisakw2wxsxb84hi36qag5x28b8pyfm33fq0dmmxm";
          }];
      };}) {
        browserName = "firefox";
        name = "firefox-bin-52.9.0esr";
        desktopName = "Firefox";
      };
```
Maybe I can go forward with adding `firefox-bin-52esr` attribute, then I will no longer need source-based Firefox. :thinking: But what is this `generated` attribute about?

> Have you tried to use old build with different LOCALE_ARCHIVE value (pointing to the _old_ version of the locale archive suitable for that old glibc)?

no, but I don't think it fails because of locales. In some iteration of debugging I found that chain of calls was `firefox` -> `ffmpeg` -> `systemd-lib` -> `glibc`. I tried then to disable `pulseaudio`, but it caused `ffmpeg` rebuild, so I gave up. Also, even when I add `config.firefox.ffmpeg = false;` it still uses ffmpeg.
