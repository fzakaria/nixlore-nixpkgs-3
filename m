From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pick-colour-picker: init at unstable-2019-10-11
Date: Sun, 15 Dec 2019 13:43:12 +0000
Message-ID: <74562.rc357979850@nixpkgs.nixlore.dev>
In-Reply-To: <74562.r332264724@nixpkgs.nixlore.dev>
References: <74562@nixpkgs.nixlore.dev> <74562.r332264724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74562#discussion_r357979850
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pick-colour-picker/default.nix b/pkgs/development/python-modules/pick-colour-picker/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    shareLoc=$(echo "$out/lib/python"*"/site-packages/nix/store/"*)
> +    mv "$shareLoc/share" "$out/share"
> +
> +    sed "s|os.environ.get('SNAP'), \"usr\"|'$out'|g" -i "$pickLoc/__main__.py"
> +    '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://kryogenix.org/code/pick/;

Please quote the URL in accordance with https://github.com/NixOS/rfcs/pull/45
