From: "instantepiphany" <instantepiphany@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl warning: setting locale failed
Date: Mon, 24 Jul 2017 13:33:05 +0000
Message-ID: <8398.c317423578@nixpkgs.nixlore.dev>
In-Reply-To: <8398@nixpkgs.nixlore.dev>
References: <8398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8398#issuecomment-317423578
X-GitHub-Login: instantepiphany
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add visibility in search engines, I was experiencing this issue with non-perl programs - bash and python to be specific. The cause for me, I believe, is that I have my system (NixOS) following the stable channel, but my user environment following the unstable channel. My theory (I don't have any understanding of locale settings or `(nixos|nixpkgs).glibcLocales`) is that my user environment (unstable) derivations were not compatible with the system locales from the stable channel.

Following @joepie91's suggestion above fixed my problem.
