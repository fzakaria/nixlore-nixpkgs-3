From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sympow: init at 1.018.1
Date: Wed, 18 Apr 2018 13:19:49 +0000
Message-ID: <38804.rc182422857@nixpkgs.nixlore.dev>
In-Reply-To: <38804.rc182096300@nixpkgs.nixlore.dev>
References: <38804@nixpkgs.nixlore.dev> <38804.rc182096300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38804#discussion_r182422857
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/sympow/default.nix b/pkgs/development/libraries/science/math/sympow/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +        cp -r ${placeholder "out"}/share/sympow/* "$SYMPOW_LOCAL"
> +        chmod -R +xw "$SYMPOW_LOCAL"
> +    fi' \
> +      --run 'cd "$SYMPOW_LOCAL"'
> +  '';
> +
> +  patches = [
> +    # don't hardcode paths

I added names (but also kept the comments, as they offer more freedom for explanation than a filename).
