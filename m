From: "mstrm" <mstrm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: Use soundtouch
Date: Thu, 01 Oct 2015 15:50:57 +0000
Message-ID: <10142.c144769079@nixpkgs.nixlore.dev>
In-Reply-To: <10142@nixpkgs.nixlore.dev>
References: <10142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10142#issuecomment-144769079
X-GitHub-Login: mstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im also running nixos x86_64 (desktop computer) and I cant reproduce the build error. I have tried:
nox-review wip --against <latest unstable channel commit: e916273>
nox-review pr 10142
nix-build ~/nixpkgs -A audacity
and they all build fine.

However the log complains about missing resample functions, so maybe setting resampler explicitly with --with-libsamplerate will fix it.

Any ideas how I can reproduce this error?
