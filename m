From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Tue, 28 Nov 2017 03:57:22 +0000
Message-ID: <24986.rc153390272@nixpkgs.nixlore.dev>
In-Reply-To: <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r153390272
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    substituteInPlace  ./setup.py \
> +    --replace "/bin/bash" ${stdenv.shell}
> +    substituteInPlace  ./Onboard/TextDomain.py \
> +    --replace "/bin/bash" "${stdenv.shell}"
> +  '';
> +
> +  postInstall = ''
> +    mkdir -p $out/share/glib-2.0/schemas/ $out/lib/girepository-1.0

Creating these directories is pointless. The first one is already created by installation script and the second would be too, if onboard generated gir bindings.
