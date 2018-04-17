From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sympow: init at 1.018.1
Date: Tue, 17 Apr 2018 14:37:25 +0000
Message-ID: <38804.rc182096300@nixpkgs.nixlore.dev>
In-Reply-To: <38804.patch.f8fbe0f1571e@nixpkgs.nixlore.dev>
References: <38804@nixpkgs.nixlore.dev> <38804.patch.f8fbe0f1571e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38804#discussion_r182096300
X-GitHub-Login: peterhoeg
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

Instead of a comment, you can pass ```name = "do_not_hardcode_paths.patch``` to ```fetchpatch``` which also makes it easier to work with.
