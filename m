From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible2: 2.2.0.0 -> 2.2.1.0
Date: Tue, 24 Jan 2017 10:26:14 +0000
Message-ID: <22056.c274765068@nixpkgs.nixlore.dev>
In-Reply-To: <22056@nixpkgs.nixlore.dev>
References: <22056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22056#issuecomment-274765068
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg the problem is that as soon as you put it outside of `python-packages.nix` it is only available for a single Python interpreter version. We don't want to have libraries in `all-packages.nix` again, since that caused a lot of problems in the past. Therefore, I use the following rule myself:

> If it is supposed to be usable as a library, call it via `python-packages.nix` and use `buildPythonPackage`. Otherwise, put it elsewhere and use `buildPythonApplication`.

I don't know whether `ansible` is supposed to be usable as a library, but clearly it is used like that.

Anyway, `buildPythonPackage` should have an `app` attribute. Either with https://github.com/NixOS/nixpkgs/pull/16672 or an `app` attribute that returns a derivation but with the `python` prefix removed from the name as is done with `buildPythonApplication`.
