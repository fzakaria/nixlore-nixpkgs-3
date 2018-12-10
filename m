From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] credstash: add standalone Python application
Date: Mon, 10 Dec 2018 12:27:49 +0000
Message-ID: <51807.rc240191189@nixpkgs.nixlore.dev>
In-Reply-To: <51807.rc240099843@nixpkgs.nixlore.dev>
References: <51807@nixpkgs.nixlore.dev> <51807.rc240099843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51807#discussion_r240191189
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/credstash/default.nix b/pkgs/development/python-modules/credstash/default.nix
> @@ -9,6 +9,8 @@ buildPythonPackage rec {
>      sha256 = "814560f99ae2409e2c6d906d878f9dadada5d1d0a950aafb6b2c0d535291bdfb";
>    };
>  
> +  postInstall = "rm $out/bin/credstash.py";

Ah, very good point
