From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Firewall should automatically allow ports for enabled services.
Date: Thu, 13 Oct 2016 09:11:31 +0000
Message-ID: <19504.c253458728@nixpkgs.nixlore.dev>
In-Reply-To: <19504@nixpkgs.nixlore.dev>
References: <19504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19504#issuecomment-253458728
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been discussed in the past, but the consensus was that services shouldn't open ports in the firewall automatically because this should be an admin decision. For example, just because I have Apache httpd running, doesn't mean I want to open it to the outside world (I'm just running it for testing). Even (say) a DHCP server may not be outward facing - I could use it to provide DHCP to local containers. SSH was an exception for historical reasons (we didn't want to risk locking people out of their machines by blocking port 22), IIRC.

However, we could add some convenience options like `services.httpd.openInFirewall` (_not_ a global option to open all enabled services in the firewall please...).
