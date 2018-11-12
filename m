From: "dpaetzel" <dpaetzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NetLogo: init 6.0.4
Date: Mon, 12 Nov 2018 15:52:34 +0000
Message-ID: <49376.rc232711012@nixpkgs.nixlore.dev>
In-Reply-To: <49376.rc232574536@nixpkgs.nixlore.dev>
References: <49376@nixpkgs.nixlore.dev> <49376.rc232574536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49376#discussion_r232711012
X-GitHub-Login: dpaetzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/netlogo/default.nix b/pkgs/applications/science/misc/netlogo/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    sha256 = "0dcd9df4dfb218826a74f9df42163fa588908a1dfe58864106936f8dfb76acec";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  installPhase = ''
> +    mkdir -pv $out/share/netlogo
> +    cp -rv app readme.md $out/share/netlogo

To be honest, I'm not sure whether that README has to be included because it documents which libraries are used within the application?
