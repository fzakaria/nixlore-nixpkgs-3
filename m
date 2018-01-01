From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ts3client is missing a library?
Date: Mon, 01 Jan 2018 16:05:23 +0000
Message-ID: <33274.c354660939@nixpkgs.nixlore.dev>
In-Reply-To: <33274@nixpkgs.nixlore.dev>
References: <33274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33274#issuecomment-354660939
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add some info, the very same version of `teamspeak_client` runs on another PC with nixos, and the only difference seems to be:
```
$ find /nix/store -name libqxcb.so
/nix/store/phscfzkf1h0p3p325rn22m4avv82yxgs-qtbase-5.6.3-bin/lib/qt-5.6/plugins/platforms/libqxcb.so
/nix/store/0ixf7xg759kfr3pbamcpbn438rzi6vqz-qtbase-5.9.3-bin/lib/qt-5.9/plugins/platforms/libqxcb.so
/nix/store/xcl0243lnpix1sdg0adbf69x963akrmp-teamspeak-client-3.1.6/lib/teamspeak/platforms/libqxcb.so
```
`qtbase` versions are more recent on the current machine where it doesn't work (on my other machine there are on version 5.9.1 and 5.6.2). Maybe `ts3client` is using a `libqxcb.so` from qtbase and breaks when they are not compatible anymore?
