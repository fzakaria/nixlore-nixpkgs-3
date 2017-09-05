From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stunt rally: fixing build with gcc6
Date: Tue, 05 Sep 2017 14:59:55 +0000
Message-ID: <29022.rc137013230@nixpkgs.nixlore.dev>
In-Reply-To: <29022.patch.2134b928ec52@nixpkgs.nixlore.dev>
References: <29022@nixpkgs.nixlore.dev> <29022.patch.2134b928ec52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29022#discussion_r137013230
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/stuntrally/gcc6.patch b/pkgs/games/stuntrally/gcc6.patch
> @@ -0,0 +1,67 @@
> [...]
> +--- i/source/vdrift/model_obj.cpp
> ++++ w/source/vdrift/model_obj.cpp
> +@@ -205,7 +205,7 @@ bool MODEL_OBJ::Save(const std::string & strFileName, std::ostream & error_outpu
> + 	std::ofstream f(strFileName.c_str());
> + 	if (!f)
> + 	{
> +-		error_output << "Error opening file for writing: " << error_output << endl;
> ++		error_output << "Error opening file for writing: " << endl;

The old code does not make any sense to me.
