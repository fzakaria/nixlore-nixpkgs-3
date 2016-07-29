From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostapd build fails when specifying libressl
Date: Fri, 29 Jul 2016 20:26:19 +0000
Message-ID: <17315.c236284777@nixpkgs.nixlore.dev>
In-Reply-To: <17315@nixpkgs.nixlore.dev>
References: <17315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17315#issuecomment-236284777
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're also using libressl instead of openssl for all packages at my company in our nixpkgs fork so we have some experience what kind of things fail and how to fix it. You can always have a look at https://github.com/mayflower/nixpkgs if we already have a patch if you happen to find other issues. We generally upstream our changes, but as libressl is not the default implementation on nixpkgs it often does not make a lot of sense to bloat the repo with patches. A fetchpatch as in this case is cheap, though. ;)
