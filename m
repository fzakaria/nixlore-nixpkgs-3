From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Mark broken master
Date: Fri, 17 Apr 2020 10:00:11 +0000
Message-ID: <85417.rc410121987@nixpkgs.nixlore.dev>
In-Reply-To: <85417.patch.71f0413cf430@nixpkgs.nixlore.dev>
References: <85417@nixpkgs.nixlore.dev> <85417.patch.71f0413cf430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85417#discussion_r410121987
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aria2p/default.nix b/pkgs/development/python-modules/aria2p/default.nix
> @@ -39,5 +40,6 @@ buildPythonPackage rec {
>      description = "Command-line tool and library to interact with an aria2c daemon process with JSON-RPC";
>      license = licenses.isc;
>      maintainers = with maintainers; [ koral ];
> +    broken = isPy38;

We use `disabled = isPy38` instead of `broken` for `pythonPackages`.
cc @FRidh
