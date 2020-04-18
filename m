From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musikcube: init at 0.90.1
Date: Sat, 18 Apr 2020 17:28:49 +0000
Message-ID: <84348.rc410726300@nixpkgs.nixlore.dev>
In-Reply-To: <84348.rc410725785@nixpkgs.nixlore.dev>
References: <84348@nixpkgs.nixlore.dev> <84348.rc410725785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84348#discussion_r410726300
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

It should also be below `buildInputs`, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887
