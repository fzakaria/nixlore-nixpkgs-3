From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.enableIPv6 is broken
Date: Thu, 14 May 2020 16:41:53 +0000
Message-ID: <87802.c628753670@nixpkgs.nixlore.dev>
In-Reply-To: <87802@nixpkgs.nixlore.dev>
References: <87802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87802#issuecomment-628753670
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're working against networkmanager itself here - I assume it sets the required sysctl's when you don't explicitly disable IPv6 for that connection.

Also, this is explained here: https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/8/html/configuring_and_managing_networking/disabling-ipv6-on-a-system-that-uses-networkmanager_configuring-and-managing-networking

I propose disabling it for the specific network manager connections before you connect to them (instead of disabling it globally), and in the long-term, ask the IT department to actually fix the problem instead of telling people to disable IPv6 ;-)
