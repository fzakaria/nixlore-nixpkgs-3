From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Tue, 28 Nov 2017 03:44:25 +0000
Message-ID: <24986.rc153389144@nixpkgs.nixlore.dev>
In-Reply-To: <24986.rc127648655@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.rc127648655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r153389144
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,134 @@
> [...]
> +  src = fetchurl {
> +    url = "https://launchpad.net/onboard/${majorVersion}/${version}/+download/${name}.tar.gz";
> +    sha256 = "01cae1ac5b1ef1ab985bd2d2d79ded6fc99ee04b1535cc1bb191e43a231a3865";
> +  };
> +
> +  doCheck = false;
> +
> +  propagatedBuildInputs = [

Only the python dependencies should be part of `propagatedBuildInputs`, everything else should go to `buildInputs` if it is a library we want to link against or something we want in any way to be used by the built program, `nativeBuildInputs` if it is only used during building the package (intltool wrapGAppsHook glibcLocales).
