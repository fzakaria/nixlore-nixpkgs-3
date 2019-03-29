From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add background option to dhcpcd
Date: Fri, 29 Mar 2019 09:08:51 +0000
Message-ID: <58526.c477923715@nixpkgs.nixlore.dev>
In-Reply-To: <58526@nixpkgs.nixlore.dev>
References: <58526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58526#issuecomment-477923715
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If dhcpcd forks immediately and systemd thinks the network is ready, isn't it possibile that programs needing to bind to an address may randomly fail if the interface is not up yet?
I'd say it's better to just disable ARP checking, this saves a significant number of seconds and should be safe in most cases.
