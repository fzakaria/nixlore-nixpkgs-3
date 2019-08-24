From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrangel : init at 4.11.7
Date: Sat, 24 Aug 2019 15:01:21 +0000
Message-ID: <67357.rc317364094@nixpkgs.nixlore.dev>
In-Reply-To: <67357.rc317362684@nixpkgs.nixlore.dev>
References: <67357@nixpkgs.nixlore.dev> <67357.rc317362684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67357#discussion_r317364094
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    src = fetchFromGitHub {
> +      owner = "f4exb";
> +      repo = "serialdv";
> +      rev = "d5830fae715f4acffa2acec33539c3a11c17a1c9";
> +      sha256 = "0swalyp8cbs7if6gxbcl7wf83ml8ch3k7ww4hws89rzpjvf070fr";
> +    };
> +    nativeBuildInputs = [ cmake ];
> +  };

I agree it should take some patience if you add them all but I think this is more consistent with the workflow around new packages. I'm myself a somewhat experienced new packages contributor as well and I've had such iteration my self which took some time because of dependencies by the same developer which were packaged separately. See https://github.com/NixOS/nixpkgs/pull/64570, https://github.com/NixOS/nixpkgs/pull/64453, and https://github.com/NixOS/nixpkgs/pull/65480 .

I think it's worth it because it's easy for the maintainers with the right permissions to review you.
