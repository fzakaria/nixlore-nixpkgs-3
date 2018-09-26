From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] terraform: update all providers and move nixos provider under terraform.withPlugins
Date: Wed, 26 Sep 2018 20:43:10 +0000
Message-ID: <47407.c424863032@nixpkgs.nixlore.dev>
In-Reply-To: <47407@nixpkgs.nixlore.dev>
References: <47407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47407#issuecomment-424863032
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli I tried moving both providers but I hit two issues that I thought were out of scope for this PR:

- `terraform-provider-ibm` provides a go package downloaded from `github.com/IBM-Cloud/terraform-provider-ibm` but the package itself expects to be cloned at `github.com/terraform-providers/terraform-provider-ibm` so this needs a special case in https://github.com/NixOS/nixpkgs/blob/0ad81753c5bea10f4c0bda9afaf76c7952756ab2/pkgs/applications/networking/cluster/terraform/providers/default.nix#L9
- `terraform-provider-libvirt` requires the `cdrtools` `propagatedBuildInputs`.

I'm hoping to first merge this PR, and work on the support for custom attributes in a separate PR.
