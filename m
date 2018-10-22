From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcetrail: init at 2018.3.55
Date: Mon, 22 Oct 2018 14:53:50 +0000
Message-ID: <47594.rc227011973@nixpkgs.nixlore.dev>
In-Reply-To: <47594.rc227010007@nixpkgs.nixlore.dev>
References: <47594@nixpkgs.nixlore.dev> <47594.rc227010007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47594#discussion_r227011973
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/default.nix b/pkgs/development/tools/sourcetrail/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +    substituteInPlace \
> +      $out/share/applications/sourcetrail.desktop \
> +      --replace /usr/bin/ $out/bin/
> +
> +    cat <<EOF > $out/bin/sourcetrail
> +      #! ${stdenv.shell} -e
> +      mkdir -p ~/.config/sourcetrail

It does, but it gets copied into the home directory without write permissions. I've tried setting write permissions for the original copy during `installPhase`, but then I got a "Permission denied" error.
