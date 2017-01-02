From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: provide /etc/hostname
Date: Mon, 02 Jan 2017 11:55:45 +0000
Message-ID: <21566.c269963278@nixpkgs.nixlore.dev>
In-Reply-To: <21566@nixpkgs.nixlore.dev>
References: <21566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21566#issuecomment-269963278
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought we wanted as little mutable stuff in /etc as possible, unless it makes sense. (eg. a service that can reconfigure itself without restarting)
In this case the contents of /etc/hostname might not even match what is returned by `hostname(2)`.
