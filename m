From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: codelite: init at 10.0
Date: Mon, 20 Feb 2017 02:36:24 +0000
Message-ID: <22816.c280974191@nixpkgs.nixlore.dev>
In-Reply-To: <22816@nixpkgs.nixlore.dev>
References: <22816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22816#issuecomment-280974191
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to rely a lot on looking for binaries at /usr/bin/ and in some cases PATH for compilers and a variety of tools. Not sure if it's better to use a pseudo FHS so it can happily find /usr/bin/make or go through the code and use substituteInPlace to replace "usr/bin" with "${gnumake}/bin" for example. By the way, I think the code expects some executables to be in the same folder as another it found previously, so I think the code would need to be patched too.
