From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PSA: systemd in initramfs
Date: Sun, 03 Nov 2019 10:54:11 +0000
Message-ID: <72401.c549124887@nixpkgs.nixlore.dev>
In-Reply-To: <72401@nixpkgs.nixlore.dev>
References: <72401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72401#issuecomment-549124887
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And since I am already writing in this issue, here is a small status update: I tweaked the systemd expression to make optional dependencies really optional. This brought the systemd’s closure size down to 68 Mb, 27 of which is glibc. I am now trying to build it with musl, and I am almost there, all the dependencies successfully cross-compiled, and now I am just staring at systemd’s compilation errors that are a result of differences between glib and musl.
