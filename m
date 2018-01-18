From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages.perf doesn't build on unstable
Date: Thu, 18 Jan 2018 16:46:02 +0000
Message-ID: <34013.c358706669@nixpkgs.nixlore.dev>
In-Reply-To: <34013@nixpkgs.nixlore.dev>
References: <34013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34013#issuecomment-358706669
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverting the commit on master fixes the build, but need to replace `stdenv.cc.prefix` with `stdenv.cc.targetPrefix` to at least fix evaluation on cross.

Since `elfutils` doesn't seem to build on cross (at least not on any architectures I've tried) I can't tell if this "works", but would be good to fix this on non-cross regardless.
