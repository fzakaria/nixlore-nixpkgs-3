From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add mill build tool
Date: Tue, 27 Nov 2018 14:08:38 +0000
Message-ID: <51110.rc236676861@nixpkgs.nixlore.dev>
In-Reply-To: <51110.rc236650531@nixpkgs.nixlore.dev>
References: <51110@nixpkgs.nixlore.dev> <51110.rc236650531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51110#discussion_r236676861
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "0.3.5";
> +    src = fetchurl {
> +     url = "https://github.com/lihaoyi/mill/releases/download/${version}/${version}";
> +     sha256 = "19ka81f6vjr85gd8cadn0fv0i0qcdspx2skslfksklxdxs2gasf8";
> +  };
> +   propagatedBuildInputs = [ jre ] ;
> +  buildInputs = [ makeWrapper gnused ] ;
> +   phases = "installPhase";

It is used to override all other phases with my own defined `installPhase`. This will crash on the unpack phase for example, since it is a binary. Maybe there are better ways doing this? I think I took this from the nix pills.
