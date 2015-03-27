From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: Fix Darwin build
Date: Fri, 27 Mar 2015 17:21:03 +0000
Message-ID: <7023.c87017534@nixpkgs.nixlore.dev>
In-Reply-To: <7023@nixpkgs.nixlore.dev>
References: <7023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7023#issuecomment-87017534
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spwhitt the correct way to use `.isClang` is `(stdenv.cc.cc.isClang or false)`, which catches the attribute-not-found error and returns false instead.

It's a bit clunky, but that's what the `.isGNU` attribute on gcc does as well.
