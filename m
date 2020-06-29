From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] summon: init at 0.8.2
Date: Mon, 29 Jun 2020 15:16:16 +0000
Message-ID: <87969.rc447049758@nixpkgs.nixlore.dev>
In-Reply-To: <87969.patch.eace830aa373@nixpkgs.nixlore.dev>
References: <87969@nixpkgs.nixlore.dev> <87969.patch.eace830aa373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87969#discussion_r447049758
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/summon/default.nix b/pkgs/development/tools/summon/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "150vrivrnzdskf8c4vxacqyl67phmmx3vn798pvc6kdjnm829hnn";
> +  };
> +
> +  vendorSha256 = "1597vrs4b7k6gkmkvf7xnd38rvjixmlcz0j7npmik9nbkm57l74m";
> +
> +  subPackages = [ "cmd" ];
> +
> +  patches = optional patchResolver [ ./resolve-paths.patch ];

Does this need to be optional? I'm not sure, what do you think @tomberek 
Also it would be nice with a short comment explaining why the patch is there.
