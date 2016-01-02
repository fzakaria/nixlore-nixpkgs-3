From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager: fix path /sbin/modprobe
Date: Sat, 02 Jan 2016 12:13:07 +0000
Message-ID: <12076.c168384463@nixpkgs.nixlore.dev>
In-Reply-To: <12076@nixpkgs.nixlore.dev>
References: <12076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12076#issuecomment-168384463
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ahh, I just saw that it uses `substituteInPlace` in the wrong files with `/run/current-system/sw/sbin/modprobe`. This silently broke when they moved this string into an other file. We should have a `substituteInPlace` which fails when it doesn't replace anything.
