From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musikcube: init at 0.90.1
Date: Sat, 18 Apr 2020 17:24:29 +0000
Message-ID: <84348.rc410725785@nixpkgs.nixlore.dev>
In-Reply-To: <84348.patch.27d8b3ef400b@nixpkgs.nixlore.dev>
References: <84348@nixpkgs.nixlore.dev> <84348.patch.27d8b3ef400b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84348#discussion_r410725785
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musikcube/default.nix b/pkgs/applications/audio/musikcube/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0xrsk23f8ds54w9zxm4ac3ldn0jrn1fgz49fnfbvmgqpqcyyd2dm";
> +  };
> +
> +  postPatch = ''
> +    sed -i 's|add_custom_command(TARGET postbuild POST_BUILD COMMAND ./strip-nix.sh)||' CMakeLists.txt
> +  '';

I prefer patches since they make it obvious when the replacement no longer applies.

Or maybe ask upstream about an option for disabling this.
