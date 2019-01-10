From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] bftools: init at 5.9.2
Date: Thu, 10 Jan 2019 20:25:02 +0000
Message-ID: <53769.rc246908942@nixpkgs.nixlore.dev>
In-Reply-To: <53769.rc246895468@nixpkgs.nixlore.dev>
References: <53769@nixpkgs.nixlore.dev> <53769.rc246895468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53769#discussion_r246908942
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bftools/default.nix b/pkgs/applications/science/biology/bftools/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  postFixup = ''
> +        for script in "$out"/bin/*; do
> +          wrapProgram "$script" --prefix PATH : "${lib.makeBinPath [ openjdk ]}"
> +        done
> +      '';
> +
> +  buildInputs = [ unzip pkgs.makeWrapper ];

Ok, sure. I tried reading the manual to understand why, and wow is the explanation hard to grok, "A list of dependencies whose host platform is the new derivation's build platform, and target platform is the new derivation's host platform. This means a -1 host offset and 0 target offset from the new derivation's platforms."
