From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jmeter: 3.3 -> 4.0
Date: Mon, 26 Feb 2018 10:21:35 +0000
Message-ID: <35655.rc170546667@nixpkgs.nixlore.dev>
In-Reply-To: <35655.rc170533356@nixpkgs.nixlore.dev>
References: <35655@nixpkgs.nixlore.dev> <35655.rc170533356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35655#discussion_r170546667
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jmeter/default.nix b/pkgs/applications/networking/jmeter/default.nix
> @@ -1,19 +1,37 @@
> [...]
> -    sha256 = "190k6yrh5casadphkv4azp4nvf4wf2q85mrfysw67r9d96nb9kk5";
> +    sha256 = "1dvngvi6j8qb6nmf5a3gpi5wxck4xisj41qkrj8sjwb1f8jq6nw4";
>    };
>  
> -  buildInputs = [ jre ];
> +  buildInputs = [ jre makeWrapper ];
> +
> +  phases = [ "unpackPhase" "installPhase" "checkPhase" "fixupPhase" ];

I also had to change the order of the `checkPhase` though.  That means I have to keep it, no?
