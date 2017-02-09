From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of md5 support for fixed-output derivations
Date: Thu, 09 Feb 2017 14:01:46 +0000
Message-ID: <4491.c278648640@nixpkgs.nixlore.dev>
In-Reply-To: <4491@nixpkgs.nixlore.dev>
References: <4491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4491#issuecomment-278648640
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just a regular reminder that `libreoffice-still` uses `md5` for a content addressed URL (there is a sha256 of the content in the expression, too, and MD5 hash is a part of the URL), and Haskell, Common Lisp and Chicken find it convenient to call packages implementing MD5 `md5`.

As for `cygwin-iso`, @aszlig is it supposed to be still usable?

I have done something about it, as the new `setup.ini` uses  SHA512 anyway, but I cannot build it and I am not sure if I am calling it right. I am sure my changes are an improvement, though.
