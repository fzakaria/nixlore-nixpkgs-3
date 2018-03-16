From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Fri, 16 Mar 2018 15:16:45 +0000
Message-ID: <36842.c373745423@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-373745423
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This is in my mind not a replacement of NixOS tests, nor a replacement of package-tests, just a way to centralize package tests (currently written in bash), give helpers for them, and make it possible to point to them from multiple packages. This way, it actually deduplicates code and allows more bugs to be found by automatic minimal testing of incoming PRs.

Nixpkgs does enough things differently that a build-time application tests might behave differently than the installed application (see ECL for an extreme example).

We are different enough to carry risk of breaking some assumption; on the other hand, many packages that have their application-integrated tests do not ship them in the normal situation, and setting up the recommended testing environment is a bit of packaging work that is not presently done. Apparently, the current practice in Nixpkgs is that if a PR reviewer feels the change deserves more scrutiny, some dependent application is built and quickly checked.

I am not trying to deduplicate existing code — the GUI tests rely on fmbt that I added specifically because it looked like the most promising tool for GUI tests, for example. I am trying to automate a part of update that currently lacks usable automation.
