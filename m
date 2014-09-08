From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stripping in multiple-output derivations
Date: Mon, 08 Sep 2014 12:18:33 +0000
Message-ID: <529.c54809505@nixpkgs.nixlore.dev>
In-Reply-To: <529@nixpkgs.nixlore.dev>
References: <529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529#issuecomment-54809505
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this issue was closed but the fix was not applied to master.

This is the reason why #3923 is failing (well, more precisely, because patchelf is not ran on all outputs), and I have verified that applying this commit ( e8b27175dbc4a0708cb6ab42bec7b9cb03c410cc ) fixes the issue.

However, since it changes stdenv, be aware that it causes everything to be rebuilt...
