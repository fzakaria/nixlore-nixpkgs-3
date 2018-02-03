From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add presentation app Spice Up
Date: Sat, 03 Feb 2018 02:59:54 +0000
Message-ID: <34546.rc165802800@nixpkgs.nixlore.dev>
In-Reply-To: <34546.patch.8a7fd9d41f06@nixpkgs.nixlore.dev>
References: <34546@nixpkgs.nixlore.dev> <34546.patch.8a7fd9d41f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34546#discussion_r165802800
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/spice-up/default.nix b/pkgs/applications/office/spice-up/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  # There is no environment variable, so we must edit the CMakeLists.txt
> +  postPatch = ''
> +    for f in $(find . -name CMakeLists.txt); do
> +      substituteInPlace $f --replace '/vapi' '/vapi --vapidir ${granite}/share/vala/vapi --vapidir ${gnome3.libgee}/share/vala/vapi'
> +    done
> +  '';
> +
> +  nativeBuildInputs = [

> XMLLINT not set and xmllint not found in path; skipping xml preprocessing.

adding `libxml2` would be nice.
