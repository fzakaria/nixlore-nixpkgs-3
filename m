From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to systemd-networkd
Date: Wed, 25 Aug 2021 14:30:59 +0000
Message-ID: <10001.c905552816@nixpkgs.nixlore.dev>
In-Reply-To: <10001@nixpkgs.nixlore.dev>
References: <10001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10001#issuecomment-905552816
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion `networking.*` is awful, it tries to abstract over networkd while having about 0 options, you can't even change DNS while using DHCP, can't set DNSSEC, DOT config.

Why try to invent a bicycle, why try to make some wrappers around networkd? 
Maybe instead we should just switch to networkd by itself, aka `systemd.network.*`?
It would be much easier to maintain this.

What do you think?
