From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mariadb failing on darwin
Date: Wed, 03 Jun 2015 18:44:54 +0000
Message-ID: <8155.c108570759@nixpkgs.nixlore.dev>
In-Reply-To: <8155@nixpkgs.nixlore.dev>
References: <8155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8155#issuecomment-108570759
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this as well, the next problem is that cmake tries to run `/var/empty/bin/libtool` which obviously doesn't exist.. I haven't had a chance to figure out **why** it's looking for libtool in `/var/empty` though instead of just looking in the PATH.
