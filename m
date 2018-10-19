From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MCFM: init at 8.2
Date: Fri, 19 Oct 2018 03:00:07 +0000
Message-ID: <48674.rc226523127@nixpkgs.nixlore.dev>
In-Reply-To: <48674.rc226470130@nixpkgs.nixlore.dev>
References: <48674@nixpkgs.nixlore.dev> <48674.rc226470130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48674#discussion_r226523127
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/MCFM/default.nix b/pkgs/applications/science/physics/MCFM/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mkdir "$out"/share
> +    mv Bin/ "$out"/share/MCFM/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Monte Carlo for FeMtobarn processes";
> +    homepage = https://mcfm.fnal.gov;
> +    license = licenses.free;

People working on this software are supported by US DOE or NSF grants, this research is not classified, so it must be public domain. It also setup to link against qcdloop, which is under GPL3, so resulting binaries must be GPL3 as well.
