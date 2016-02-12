From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.firewall: We are not good ICMP citizens by default
Date: Fri, 12 Feb 2016 15:29:34 +0000
Message-ID: <12927.c183373793@nixpkgs.nixlore.dev>
In-Reply-To: <12927@nixpkgs.nixlore.dev>
References: <12927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12927#issuecomment-183373793
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing is, I don't necessarily want things listening outwards. I could spin up a small mysql database for a local service. I want it enabled, but I don't want it accessible to the outside world. It doesn't seem silly to be more restrictive by default, in a world full of zero-days and services that may be unexpectedly listening  outwards.

Edit: and yes, I'm aware that I can instruct things to only listen on the local interface, but I don't want the unsafe thing to happen by default, and lots of things default to listening on 0.0.0.0.
