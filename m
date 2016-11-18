From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot failing since update to linux-4.8 with grsecurity
Date: Fri, 18 Nov 2016 14:50:35 +0000
Message-ID: <20490.c261549648@nixpkgs.nixlore.dev>
In-Reply-To: <20490@nixpkgs.nixlore.dev>
References: <20490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20490#issuecomment-261549648
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're running grsecurity-3.1-4.8.7-201611102210.patch? Then you must be using a custom config that somehow circumvents the bogus module.

The error in question is

> /tmp/nix-build-linux-4.8.7.drv-0/linux-4.8.7/kernel/power/snapshot.c:1157:6: error: redefinition of 'clear_free_pages'
>  void clear_free_pages(void)
