From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Fri, 21 Jul 2023 12:30:23 +0000
Message-ID: <66762.c1645506746@nixpkgs.nixlore.dev>
In-Reply-To: <66762@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#issuecomment-1645506746
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not including ssl is too restrictive as a lot of applications need internet access nowadays, has there been any talk about adding it back?

IIRC this is used to build glibc, which needs some python in its build system and other small usecases, where we want it to be as minimal as possible. Pulling in openssl into that wouldn't work.

If you want another python, you might want to use just plain `python3`, or compose your own, playing with these parameters:

![image](https://github.com/NixOS/nixpkgs/assets/183879/f45512a6-a8d2-48d3-a5f8-9494f058137b)
