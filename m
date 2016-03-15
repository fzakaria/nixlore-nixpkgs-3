From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to make services wait on network to be up? (and other sequencing problems)
Date: Tue, 15 Mar 2016 21:17:21 +0000
Message-ID: <13944.c197023887@nixpkgs.nixlore.dev>
In-Reply-To: <13944@nixpkgs.nixlore.dev>
References: <13944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13944#issuecomment-197023887
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can see my latest attempt here: https://github.com/colemickens/nixpkgs/blob/cmpkgs-azure/nixos/modules/services/networking/flannel.nix#L57

Despite what's listed, the only thing that prevents flannel from starting too early is the `routewait` trick I have in place.
