From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to make services wait on network to be up? (and other sequencing problems)
Date: Thu, 17 Mar 2016 18:27:30 +0000
Message-ID: <13944.c198019089@nixpkgs.nixlore.dev>
In-Reply-To: <13944@nixpkgs.nixlore.dev>
References: <13944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13944#issuecomment-198019089
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> network-online.target is a target that actively waits until the nework is "up", where the definition of "up" is defined by the network management software. 

I suppose network-online at minimum is that one interface have been configured for Ethernet access.

The definition of these network targets seems to be very loose so I don't know where it implied having network-online.target would be sufficient.

I think the ExecStartPre script you wrote should work, but I would try to move this into a separate service so that should be similar to how NetworkManager-wait-online works.
