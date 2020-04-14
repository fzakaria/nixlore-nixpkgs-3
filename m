From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminus: 1.0.0-alpha.42 -> 1.0.106
Date: Tue, 14 Apr 2020 15:12:43 +0000
Message-ID: <85212.rc408216557@nixpkgs.nixlore.dev>
In-Reply-To: <85212.rc408138404@nixpkgs.nixlore.dev>
References: <85212@nixpkgs.nixlore.dev> <85212.rc408138404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85212#discussion_r408216557
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/terminus/default.nix b/pkgs/applications/misc/terminus/default.nix
> @@ -28,16 +88,22 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} \
> +        "$out/opt/Terminus/terminus"
> +
> +    wrapProgram $out/bin/terminus \
> +        "''${gappsWrapperArgs[@]}" \
> +        --prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/" \
> +        --prefix LD_LIBRARY_PATH : ${libPath}

Thanks for your help, but with the proposed changes I'm always getting some kind of error. I'm not that familiar with those functions, and my try-and-error approach is not effective. I copied that approach from the `discord` derivation. Unfortunately, I don't have time to spend on this, feel free to close this PR if it makes sense to you.
