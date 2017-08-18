From: "jamtrott" <jamtrott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_SSL_CERT_FILE with mercurial (hg) on MacOS
Date: Fri, 18 Aug 2017 14:01:24 +0000
Message-ID: <27928.c323361994@nixpkgs.nixlore.dev>
In-Reply-To: <27928@nixpkgs.nixlore.dev>
References: <27928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27928#issuecomment-323361994
X-GitHub-Login: jamtrott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @layus and @LnL7.

I just experienced this exact same problem myself.  I can confirm that it was fixed by adding the following to ~/.hgrc:

> [web]
> cacerts = $NIX_SSL_CERT_FILE


Moreover, I have not had any such problem with git, so it seems to be just mercurial.


Hope this helps!
