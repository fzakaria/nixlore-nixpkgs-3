From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iverilog: 2017.08.12 -> 2018.12.15
Date: Fri, 28 Dec 2018 13:53:27 +0000
Message-ID: <52994.rc244326004@nixpkgs.nixlore.dev>
In-Reply-To: <52994.rc244262987@nixpkgs.nixlore.dev>
References: <52994@nixpkgs.nixlore.dev> <52994.rc244262987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52994#discussion_r244326004
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilog/default.nix b/pkgs/applications/science/electronics/verilog/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    name = "iverilog-${version}";
> -  version = "2017.08.12";
> +  version = "2018.12.15";

Yes, this would also break any lexicographic sorting/version comparisons on `.version` as well (`builtins.compareVersions`, etc). Such a rename also will break people who have installed by the existing attribute name.

But I don't think `-unstable` needs to be part of the name in any case (most of the other EDA-oriented expressions, many of which I maintain, use this same convention without `-unstable`). This is fine to merge.
