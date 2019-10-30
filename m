From: "Rakesh4G" <Rakesh4G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapproxy: init at 1.12.0
Date: Wed, 30 Oct 2019 09:42:43 +0000
Message-ID: <68628.rc340512852@nixpkgs.nixlore.dev>
In-Reply-To: <68628.rc338523146@nixpkgs.nixlore.dev>
References: <68628@nixpkgs.nixlore.dev> <68628.rc338523146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68628#discussion_r340512852
X-GitHub-Login: Rakesh4G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mapproxy/default.nix b/pkgs/applications/misc/mapproxy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  prePatch = ''
> +    substituteInPlace mapproxy/util/ext/serving.py --replace "args = [sys.executable] + sys.argv" "args = sys.argv"
> +  '';
> +
> +  buildInputs = [
> +    pillow
> +    pyyaml
> +    python3Packages.pyproj

Removed.
