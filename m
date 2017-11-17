From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing __sincos header on macOS
Date: Fri, 17 Nov 2017 01:09:34 +0000
Message-ID: <31725.c345114405@nixpkgs.nixlore.dev>
In-Reply-To: <31725@nixpkgs.nixlore.dev>
References: <31725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31725#issuecomment-345114405
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep it looks like Firefox sees __sincos in -lm and assumes its available in the include. A simple patch fixes it (jsmath.cpp will just use (sin . cos) instead).
