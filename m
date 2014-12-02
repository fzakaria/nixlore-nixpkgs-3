From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `~/.profile` never gets called
Date: Tue, 02 Dec 2014 14:21:49 +0000
Message-ID: <5200.c65237019@nixpkgs.nixlore.dev>
In-Reply-To: <5200@nixpkgs.nixlore.dev>
References: <5200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5200#issuecomment-65237019
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What bash does is indeed explained in `man bash`, and it's probably the same on any distro. (I'm not sure about Debian-based ones where the default shell is **not** bash.)

I believe the general intention is that `~/.profile` gets sourced by login shells, and the environment subsequently gets passed to all child processes (including all usual shells).

This issue seems a misunderstanding to me (and not NixOS-specific anyway).
