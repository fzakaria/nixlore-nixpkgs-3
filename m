From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 16 Dec 2016 16:19:52 +0000
Message-ID: <21150.c267631376@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-267631376
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra as it seems, nscd only forwards requests for services it supports and caching is switched on, for.  We have to be aware that using nscd for all NSS modules is essentially a hack. Since nscd only support `passwd, group, hosts, services, or netgroup` according to `man 5 nscd.conf`, it means NSS modules for networks, ethers, protocols and automount (which affects SSSD) still won't be supported this way.
