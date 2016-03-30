From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting networking.firewall.checkReversePath prevents DHCP server to work
Date: Wed, 30 Mar 2016 05:42:49 +0000
Message-ID: <10101.c203257478@nixpkgs.nixlore.dev>
In-Reply-To: <10101@nixpkgs.nixlore.dev>
References: <10101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10101#issuecomment-203257478
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, the workaround is invalid. I need to turn firewall of to get dhcp working for my kvm guests.

You also will have to allow port 67 UDP incoming to make DHCP work.

I have a local commit to fix the DHCP issue but keep the reverse path filtering enabled. Will get that into shape soon.
