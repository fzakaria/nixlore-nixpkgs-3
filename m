From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] terraform: update all providers and move nixos provider under terraform.withPlugins
Date: Wed, 26 Sep 2018 20:36:39 +0000
Message-ID: <47407.c424860950@nixpkgs.nixlore.dev>
In-Reply-To: <47407@nixpkgs.nixlore.dev>
References: <47407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47407#issuecomment-424860950
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit moving "official" and "standalone" providers into the same namespace makes a lot of sense, thanks :-)

Could you also move the two remaining providers, `terraform-provider-ibm` and `terraform-provider-libvirt` in there?

The former one should be completely straightforward, for the latter one we would need to add a way to `overrideAttrs`, setting `(propagated)buildInputs` - either from `update-all`, or in `providers/default.nix`.
