From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: All stdenvs should have a generic libc attribute
Date: Sun, 08 Feb 2015 09:52:05 +0000
Message-ID: <6221.c73404127@nixpkgs.nixlore.dev>
In-Reply-To: <6221@nixpkgs.nixlore.dev>
References: <6221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6221#issuecomment-73404127
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

General `stdenv.libc` certainly makes sense to me.

If we just add `libc` attribute to linux stdenv without removing `glibc` attribute, then nothing should break. Even after changing `stdenv.glibc` occurences to `stdenv.libc`, nothing should even need to rebuild.
