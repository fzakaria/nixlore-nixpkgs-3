From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musikcube: init at 0.90.1
Date: Tue, 21 Apr 2020 00:30:04 +0000
Message-ID: <84348.rc411782679@nixpkgs.nixlore.dev>
In-Reply-To: <84348.rc410725785@nixpkgs.nixlore.dev>
References: <84348@nixpkgs.nixlore.dev> <84348.rc410725785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84348#discussion_r411782679
X-GitHub-Login: aanderse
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

As always thank you for the wonderful review @jtojnar. I hope what I have pushed meets your standards. I went ahead and made a request upstream as well: https://github.com/clangen/musikcube/issues/339.
