From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireguard: 0.0.20190406 -> 0.0.20190531 and Change peers without tearing down the interface, handle DNS failures better
Date: Thu, 20 Jun 2019 19:06:44 +0000
Message-ID: <62325.c504146007@nixpkgs.nixlore.dev>
In-Reply-To: <62325@nixpkgs.nixlore.dev>
References: <62325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62325#issuecomment-504146007
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On latest nixos unstable it still fails to properly start the wg peers.

And use domain names instead of IP addresses and it will very likely fail for you also becuase of missing dns resolution during boot up. Your test case just won't cover real bootup missing dns.

Simple solution would probably be to change the wg peer type from oneshot to simple with retry on fail. At least when this was the case before, everything worked fine.
