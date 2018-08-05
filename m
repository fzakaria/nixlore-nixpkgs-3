From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: initrd/luks: allow to reuse passphrases, cleanup
Date: Sun, 05 Aug 2018 22:42:45 +0000
Message-ID: <29441.c410553927@nixpkgs.nixlore.dev>
In-Reply-To: <29441@nixpkgs.nixlore.dev>
References: <29441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29441#issuecomment-410553927
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij I first checked empirically whether `ash` verified with `-n` before adkin. It did, even though it's missing from its `--help` output.

Additionally, here's the part where it happens:

 * https://github.com/mirror/busybox/blob/c2aa218f23a4e952746ebef7bb86668c6255471c/shell/hush.c#L9740-L9742

This is as described in *The Open Group Base Specifications Issue 7, 2018 edition*, as linked from the [busybox shell's readme](https://github.com/mirror/busybox/blob/c2aa218f23a4e952746ebef7bb86668c6255471c/shell/README#L62-L66)

> ##### -n
> The shell shall read commands but does not execute them; this can be used to check for shell script syntax errors. An interactive shell may ignore this option.

 * http://pubs.opengroup.org/onlinepubs/9699919799/utilities/V3_chap02.html
