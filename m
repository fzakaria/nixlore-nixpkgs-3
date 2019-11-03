From: "jglukasik" <jglukasik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_tile: init at unstable-2017-01-08
Date: Sun, 03 Nov 2019 21:30:28 +0000
Message-ID: <70365.c549180783@nixpkgs.nixlore.dev>
In-Reply-To: <70365@nixpkgs.nixlore.dev>
References: <70365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70365#issuecomment-549180783
X-GitHub-Login: jglukasik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay, and thanks for getting my attention back on this; I realized my `maintainers` line had an issue (I copied it in a different place that had `inherit (stdenv.lib) maintainers` at the top of the file). Just updated my commit with that fix ( `+  meta = with stdenv.lib; {` )

As for a config snippet, I've been using the following (real url replaced with XXXX here)
```
services = {
    httpd = {
       enable = true;
       adminAddr = "fake@XXXX.com";
       hostName = "XXXX.com";
       extraModules = [
         { name = "tile"; path = "${pkgs.apacheHttpdPackages.mod_tile}/modules/mod_tile.so"; }
       ];
    };
};
```

This should enable a debug page at `/mod_tile`, which i confirm by running:
```
jgl@xps ~ $ curl XXXX.com/mod_tile
NoResp200: 0
NoResp304: 0
NoResp404: 0
NoResp503: 0
NoResp5XX: 0
NoRespOther: 0
NoFreshCache: 0
NoOldCache: 0
NoVeryOldCache: 0
NoFreshRender: 0
NoOldRender: 0
NoVeryOldRender: 0
NoRespZoom00: 0
NoTileBufferReads: 0
DurationTileBufferReads: 0
NoTileBufferReadZoom00: 0
DurationTileBufferReadZoom00: 0
jgl@xps ~ $ 
```
