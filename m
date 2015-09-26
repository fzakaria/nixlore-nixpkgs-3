From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpd on darwin
Date: Sat, 26 Sep 2015 01:25:57 +0000
Message-ID: <8891.c143388939@nixpkgs.nixlore.dev>
In-Reply-To: <8891@nixpkgs.nixlore.dev>
References: <8891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8891#issuecomment-143388939
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps it would be better to add the flags to `all-packages.nix` instead, eg

```
mpd = callPackage ../servers/mpd {
     aacSupport    = config.mpd.aacSupport or true;
     clientSupport = config.mpd.clientSupport or false;
     ffmpegSupport = config.mpd.ffmpegSupport or true;
     opusSupport   = config.mpd.opusSupport or true;
     jackSupport = !stdenv.isDarwin;
     pulseaudioSupport = !stdenv.isDarwin;
};
```
