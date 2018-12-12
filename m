From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftclient: init at 3.6.0
Date: Wed, 12 Dec 2018 09:23:08 +0000
Message-ID: <51815.rc240934664@nixpkgs.nixlore.dev>
In-Reply-To: <51815.rc240579168@nixpkgs.nixlore.dev>
References: <51815@nixpkgs.nixlore.dev> <51815.rc240579168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51815#discussion_r240934664
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/swiftclient/default.nix b/pkgs/tools/admin/swiftclient/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  propagatedBuildInputs = [ requests six pbr ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    homepage = https://github.com/openstack/python-swiftclient;
> +    description = "Python bindings to the OpenStack Object Storage API";
> +    license = licenses.apache;

It's not weird (unfortunately) since a normal nix-build doesn't even touch the meta attributes (aside, I think, from checking for unfree licenses)
