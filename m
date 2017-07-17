From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hid-listen: init at 1.01
Date: Mon, 17 Jul 2017 22:02:22 +0000
Message-ID: <27455.rc127837948@nixpkgs.nixlore.dev>
In-Reply-To: <27455.rc127831754@nixpkgs.nixlore.dev>
References: <27455@nixpkgs.nixlore.dev> <27455.rc127831754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27455#discussion_r127837948
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hid-listen/default.nix b/pkgs/tools/misc/hid-listen/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    name = "hid_listen_${version}";
> +    url = "https://www.pjrc.com/teensy/hid_listen_${version}.zip";
> +    sha256 = "0sd4dvi39fl4vy880mg531ryks5zglfz5mdyyqr7x6qv056ffx9w";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv ./hid_listen $out/bin/$hid_listen

Oh, that is a mistake.
nice catch!
I will fix this tomorrow.
