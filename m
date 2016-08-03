From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do we use kdeApp wrapper for applications not part of the official KDE Applications?
Date: Wed, 03 Aug 2016 15:13:31 +0000
Message-ID: <17467.c237267567@nixpkgs.nixlore.dev>
In-Reply-To: <17467@nixpkgs.nixlore.dev>
References: <17467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17467#issuecomment-237267567
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be better to use `kdeDerivation` instead of `kdeApp`. `kdeDerivation` has all the typical options for CMake and it will work with `kdeWrapper`. `kdeApp` adds versions, sources, and metadata on top of `kdeDerivation`; you can always override those settings, but if you forgot one of them, you might not get what you expect.
