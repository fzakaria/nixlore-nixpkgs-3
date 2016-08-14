From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Found workaround] Steam broken with radeon foss drivers on unstable (16.03pre71289.7ae05ed)
Date: Sun, 14 Aug 2016 12:48:16 +0000
Message-ID: <10950.c239671889@nixpkgs.nixlore.dev>
In-Reply-To: <10950@nixpkgs.nixlore.dev>
References: <10950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10950#issuecomment-239671889
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

heh
i was told on irc that newStdcpp didnt work, but after hacking up my mesa source to show better errors i got
`libGL error: dlopen /run/opengl-driver-32/lib/dri/radeonsi_dri.so failed (/steamrt/i386/usr/lib/i386-linux-gnu/libstdc++.so.6: version `GLIBCXX_3.4.21' not found (required by /run/opengl-driver-32/lib/dri/radeonsi_dri.so))`

so i tried `nix-build -E 'with import <nixpkgs> {}; steam.override { newStdcpp = true; }' && ./result/bin/steam` and now it works just fine

though dosbox went full-screen mirrored, and failed to restore the monitor layout upon exit
