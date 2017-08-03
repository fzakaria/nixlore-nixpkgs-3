From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pulseaudio: Fix for missing zeroconf module
Date: Thu, 03 Aug 2017 02:40:17 +0000
Message-ID: <27885.c319852121@nixpkgs.nixlore.dev>
In-Reply-To: <27885@nixpkgs.nixlore.dev>
References: <27885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27885#issuecomment-319852121
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this, but I think there is a little more to it than this.

A variable ```binary``` is defined as ```binary = "${getBin overriddenPackage}/bin/pulseaudio";``` which is then used in ```client.conf``` so ```overriddenPackage``` is forced. That is not part of your patch but please make sure that the proper package is used all the way through.
