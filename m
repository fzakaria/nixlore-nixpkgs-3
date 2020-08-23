From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.git-fast-export: 190107 -> 200213, fix
Date: Sun, 23 Aug 2020 12:58:19 +0000
Message-ID: <87227.rc475216616@nixpkgs.nixlore.dev>
In-Reply-To: <87227.patch.b91ad4289615@nixpkgs.nixlore.dev>
References: <87227@nixpkgs.nixlore.dev> <87227.patch.b91ad4289615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87227#discussion_r475216616
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/fast-export/default.nix b/pkgs/applications/version-management/git-and-tools/fast-export/default.nix
> @@ -27,11 +28,33 @@ stdenv.mkDerivation rec {
> [...]
> +    mkdir repo-git
> +    pushd repo-git
> +    ${git}/bin/git init
> +    ${git}/bin/git config core.ignoreCase false  # for darwin
> +    $out/bin/hg-fast-export.sh -r ../repo-hg/ --hg-hash
> +    for s in "foo" "bar" "baz" ; do
> +      (${git}/bin/git show | grep $s > /dev/null) && echo $s found
> +    done

Do we need to `popd` here?
