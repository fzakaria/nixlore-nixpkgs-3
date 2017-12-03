From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Sun, 03 Dec 2017 08:26:52 +0000
Message-ID: <24986.rc154517368@nixpkgs.nixlore.dev>
In-Reply-To: <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r154517368
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,144 @@
> [...]
> +
> +    # killall is dangerous on non-gnu platforms. Use pkill instead.
> +    substituteInPlace  ./setup.py \
> +      --replace "/bin/bash" ${stdenv.shell} \
> +      --replace '"killall",' '"${procps}/bin/pkill", "-x",'
> +
> +    substituteInPlace  ./Onboard/TextDomain.py \
> +      --replace "/bin/bash" "${stdenv.shell}"

It looks like /usr/bin/bash is only used as an example of path for test here, no need to patch it.
