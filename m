From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Thu, 19 Nov 2020 18:18:49 +0000
Message-ID: <64319.rc527101038@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc527091922@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc527091922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r527101038
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +    "-nostdinc++"
> +    "-isystem" "${glibc.dev}/include"
> +    "-I" "${unwrapped}/include"
> +    "-I" "${unwrapped}/lib/clang/5.0.2/include"
> +  ];
> +
> +  # Autodetect the include paths for the compiler used to build Cling, in the same way Cling does at
> +  # https://github.com/root-project/cling/blob/master/lib/Interpreter/CIFactory.cpp#L108:L112

Oops, that was supposed to be `v0.7`. Fixed
