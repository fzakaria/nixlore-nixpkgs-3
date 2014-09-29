From: "user318" <user318@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vulnerable to CVE-2014-7186
Date: Mon, 29 Sep 2014 17:14:59 +0000
Message-ID: <4299.c57194886@nixpkgs.nixlore.dev>
In-Reply-To: <4299@nixpkgs.nixlore.dev>
References: <4299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4299#issuecomment-57194886
X-GitHub-Login: user318
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> typically the interpreter paths are hardcoded, and only scripts not managed by nix use /bin/sh

Are calls from different languages, that are wrapping command calls into /bin/sh, is hardcoded to nix store too? See for example this:
http://perltricks.com/article/115/2014/9/26/Shellshock-and-Perl
I belive that Python and PHP should have such behaviour too.
It is really easy to change this in configuration.nix:

<pre>environment.binsh = "${pkgs.dash}/bin/dash";</pre>

But by default it refers to bash and that makes default setup less secure in the light of all this.
