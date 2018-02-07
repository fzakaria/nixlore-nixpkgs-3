From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freeradius : init - Added freeradius service
Date: Wed, 07 Feb 2018 07:32:22 +0000
Message-ID: <34587.c363681578@nixpkgs.nixlore.dev>
In-Reply-To: <34587@nixpkgs.nixlore.dev>
References: <34587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34587#issuecomment-363681578
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case, we could do the following:
a. generate radius config (at least `clients.conf` and `users` files) with predefined keys
b. start the freeradius service
c. use the included radclient like so `echo "User-Name=xxx,Password=xxx" | sudo radclient -s <your-server-ip> auth <shared secret>` (example taken from [here](https://www.linotp.org/doc/latest/part-management/troubleshooting/radius_test.html)) and verify output/return code

However,
1. The configuration for freeradius consists on multiples files and folders (currently, I have 284 files in my config, which I constructed from the vanilla freeradius config).
2. I don't know which are strictly required.

What I suggest regarding tests is that we wait until we provide nixos configuration options (at least defining `clients.conf` and `users`) to generate a full working config (providing the other required files statically). With the complete configuration, we can start the server and perform tests.
