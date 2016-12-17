From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Sat, 17 Dec 2016 17:57:18 +0000
Message-ID: <21150.c267776868@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-267776868
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 unfortunately and quite paradoxically that will break SSSD. @edolstra doesn't like the original approach to load NSS modules from a fixed location to circumvent the circular sssd->glibc->sssd dependency problem, so we're essentially abusing nscd as a no-cache module loader. I'm not 100% happy with it, but it does actually work.
