From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fdroidserver: 2016-05-31 -> 1.1
Date: Mon, 28 Jan 2019 15:05:15 +0000
Message-ID: <54813.rc251452064@nixpkgs.nixlore.dev>
In-Reply-To: <54813.patch.98ff153a958b@nixpkgs.nixlore.dev>
References: <54813@nixpkgs.nixlore.dev> <54813.patch.98ff153a958b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54813#discussion_r251452064
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docker-py/default.nix b/pkgs/development/python-modules/docker-py/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +      inherit pname version;
> +      sha256 = "05f49f6hnl7npmi7kigg0ibqk8s3fhzx1ivvz1kqvlv4ay3paajc";
> +  };
> +
> +  # To make this work, we have to patch away the == requirements in
> +  # test-requirements.txt. Then, however, we notice notice that the
> +  # tests open network connections, which fails. So comment this out
> +  # for now.

Stating that the tests access the network suffices.
