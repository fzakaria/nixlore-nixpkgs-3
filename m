From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc: Add chromecast support
Date: Sat, 30 Mar 2019 14:02:52 +0000
Message-ID: <58365.c478248638@nixpkgs.nixlore.dev>
In-Reply-To: <58365@nixpkgs.nixlore.dev>
References: <58365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58365#issuecomment-478248638
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp Avahi is running and nssmdns is enabled, if that's what you mean. Is it working for you?

Reading an older VLC PR: https://github.com/NixOS/nixpkgs/pull/35124#issuecomment-385791097

Sounds like we need VLC's own libmicrodns packaged before this will work: https://github.com/videolabs/libmicrodns

Edit: Indeed building with `--enable-microdns`:

```
...
checking for microdns... no
configure: error: Library microdns needed for microdns was not found
```
