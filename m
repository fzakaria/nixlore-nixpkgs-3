From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: moreutils: 0.61 won't build on darwin
Date: Mon, 19 Jun 2017 22:10:51 +0000
Message-ID: <26720.c309588056@nixpkgs.nixlore.dev>
In-Reply-To: <26720@nixpkgs.nixlore.dev>
References: <26720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26720#issuecomment-309588056
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to do CC=cc; in the builder. Here's the diff that caused the break:

https://git.joeyh.name/index.cgi/moreutils.git/commit/?id=089fa36ad806246278b43df8dadb9a7882d39e54
