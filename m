From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototool: init at 1.8.0
Date: Sun, 30 Jun 2019 02:38:40 +0000
Message-ID: <63887.rc298816196@nixpkgs.nixlore.dev>
In-Reply-To: <63887.patch.3c837e213a5c@nixpkgs.nixlore.dev>
References: <63887@nixpkgs.nixlore.dev> <63887.patch.3c837e213a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63887#discussion_r298816196
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/prototool/default.nix b/pkgs/development/tools/prototool/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "0m6g5p3jyf0ja5j9rqmw8mhipdqxk7rcxm0plmh65bxk1n22fzjc";
> +  };
> +
> +  modSha256 = "0l4nqb1c1lqqk70l9qwib1azavxlwghi2fv5siwrr5zw4jysz5ml";
> +
> +  subPackages = [ "cmd/prototool" ];

I think it would make sense to a dependency on protoc and wrap prototool and set PROTOTOOL_PROTOC_BIN_PATH and PROTOTOOL_PROTOC_WKT_PATH so that prototool uses the version of protoc in this repo.
