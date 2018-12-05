From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Wed, 05 Dec 2018 16:39:48 +0000
Message-ID: <51551.c444553420@nixpkgs.nixlore.dev>
In-Reply-To: <51551@nixpkgs.nixlore.dev>
References: <51551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51551#issuecomment-444553420
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 agreed, I'll work on some documentation for the change. I expect some configs have been relying on the fact that the process was starting as root -- but I don't know yet how common that is or how hard to fix that is though (and I guess we won't really know until this is pushed to users...). Note that for the ACME case, if you use the useACME = true; option of nginx vhosts, the permissions should already be nginx:nginx and not root:root.
