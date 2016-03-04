From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hostname error check for fetch-ec2 job
Date: Fri, 04 Mar 2016 16:32:41 +0000
Message-ID: <8126.c192344973@nixpkgs.nixlore.dev>
In-Reply-To: <8126@nixpkgs.nixlore.dev>
References: <8126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8126#issuecomment-192344973
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was looking back over this and `ec2-data.nix` changed so this doesn't apply right now.  I'll retest with the reworked file, it may not be an issue now.

But to address your earlier comment about `hostname == ""`, thats the pattern that I see set in all of the image creation for amazon/azure/google (eg https://github.com/NixOS/nixpkgs/blob/27016659046a8f8e7b4fd61ecbceaf9f5e306258/nixos/modules/virtualisation/amazon-image.nix#L139) and some others.  But if you were to bake your own AMI and set a hostname, this wouldn't kick in.
