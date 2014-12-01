From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloud-init: add expression and service
Date: Mon, 01 Dec 2014 13:20:54 +0000
Message-ID: <5196.c65063330@nixpkgs.nixlore.dev>
In-Reply-To: <5196@nixpkgs.nixlore.dev>
References: <5196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5196#issuecomment-65063330
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that cloud-init seems quite incompatible with the nix way. Let me detail the main use case for that tool.

We're in a cloud environment, and the cloud provider created a standard nixos image. The user create a new nixos instance. On the first run, cloud-init retrieve the user ssh public key and puts it in authorized_keys, it retrieves the hostname and set it, and resizes the partition to use all the space allocated by the user.

So, in one word, cloud-init customize a standard image for a specific user. That kind of tool (https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/ec2-data.nix#L32 does part of this) is needed to make the new instance available to the user without using a default password.

This approach is not very nice, but it is needed, because we must do some configuration using metadata that we can only get once the system is booted, not when we build it. Putting it in `configuration.nix` would work, but it would be overriden by nixops.
