From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Fri, 21 Sep 2018 05:14:58 +0000
Message-ID: <32045.c423415707@nixpkgs.nixlore.dev>
In-Reply-To: <32045@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#issuecomment-423415707
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I suspect that RuntimeDirectory and RuntimeDirectoryPreserve is both set. 

That's not the problem:
  - ```RuntimeDirectory``` creates the directory
 - ```RuntimeDirectoryPreserve``` ensures that it doesn't get removed when the service is stopped

Are we sure that lircd actually supports socket activation? If not, the socket gets created by the socket unit and lircd then dies because it tries to create a socket that already exists.

I don't have hardware to test this out on so I'm inclined to revert this until it's tested properly by someone with the correct hardwrae.
