From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signal-desktop: init at 1.0.35
Date: Mon, 06 Nov 2017 23:53:05 +0000
Message-ID: <31335.rc149238983@nixpkgs.nixlore.dev>
In-Reply-To: <31335.patch.2e55ae468662@nixpkgs.nixlore.dev>
References: <31335@nixpkgs.nixlore.dev> <31335.patch.2e55ae468662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31335#discussion_r149238983
X-GitHub-Login: NickHu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +      else
> +        throw "Signal for Desktop is not currently supported on ${stdenv.system}";
> +
> +    nativeBuildInputs = [ dpkg ];
> +    unpackPhase = "true";
> +    buildCommand = ''
> +      mkdir -p $out
> +      dpkg -x $src $out

I think this should be in the `unpackPhase`
