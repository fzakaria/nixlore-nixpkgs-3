From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove PKG_CONFIG_PATH/PERL5LIB environment variables
Date: Tue, 23 Oct 2018 11:37:06 +0000
Message-ID: <38791.c432210964@nixpkgs.nixlore.dev>
In-Reply-To: <38791@nixpkgs.nixlore.dev>
References: <38791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38791#issuecomment-432210964
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what your point is here, but it's pretty easy for libraries like this to end up in your system because of propagated inputs. I would personally prefer to go even further and remove `/lib` from the system profile altogether, however there are some practical reasons why we can't do that. That said I understand this might be convenient in some cases and it's possible to configure (for more than just perl packages) but it shouldn't be enabled by default IMHO.
