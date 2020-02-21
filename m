From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clingcon: init at 3.3.0
Date: Fri, 21 Feb 2020 22:30:47 +0000
Message-ID: <80719.rc382837277@nixpkgs.nixlore.dev>
In-Reply-To: <80719.patch.202c2a8effa5@nixpkgs.nixlore.dev>
References: <80719@nixpkgs.nixlore.dev> <80719.patch.202c2a8effa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80719#discussion_r382837277
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/potassco/clingcon.nix b/pkgs/applications/science/logic/potassco/clingcon.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "clingcon";
> +  version = "3.3.0";
> +  name = "${pname}-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "potassco";
> +    repo = "${pname}";
> +    rev = "d36fd87c8937b0ae2b39593aab26f3eb717749d3";

Why don't you use `version` (without quotes) or `v${version}` (or what ever upstream uses to tag it's releases)?
