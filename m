From: "ram-on" <ram-on@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos forwardports not working for me
Date: Sat, 07 Jun 2025 13:25:58 +0000
Message-ID: <28721.c2952490724@nixpkgs.nixlore.dev>
In-Reply-To: <28721@nixpkgs.nixlore.dev>
References: <28721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28721#issuecomment-2952490724
X-GitHub-Login: ram-on
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This hasn't worked for me. Not sure if it's because I'm trying to forward to a VM?

My tests were carried out on a VM.  Try:

> iptables -A PREROUTING -t nat -i enp1s0 -p TCP --dport 5000 -j REDIRECT --to-port 9000

Don't forget to open the firewall respective ports.
