From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: openstackclient: 1.7.1 -> 3.11.0
Date: Thu, 18 May 2017 17:29:56 +0000
Message-ID: <25898.rc117307217@nixpkgs.nixlore.dev>
In-Reply-To: <25898.patch.6a883f82ce90@nixpkgs.nixlore.dev>
References: <25898@nixpkgs.nixlore.dev> <25898.patch.6a883f82ce90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25898#discussion_r117307217
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/openstack/openstackclient/default.nix b/pkgs/applications/virtualization/openstack/openstackclient/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    inherit pname version;
> +    sha256 = "79fc71a0234f212fc4cccb53b64763be7753e02c1666957a6210b16e8c68c2f6";
> +  };
> +
> +  # We don't have build requires
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [

Might as well use `propagatedBuildInputs = lib.attrValues generated;` considering they'are all propagated anyhow.
