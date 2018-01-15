From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: init at v2.4.0
Date: Mon, 15 Jan 2018 13:56:58 +0000
Message-ID: <33853.rc161524738@nixpkgs.nixlore.dev>
In-Reply-To: <33853.patch.adfeacc547d7@nixpkgs.nixlore.dev>
References: <33853@nixpkgs.nixlore.dev> <33853.patch.adfeacc547d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33853#discussion_r161524738
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    cd $NIX_BUILD_TOP/go/bin
> +    zip -q -A teleport
> +    popd
> +    '';
> +
> +  dontStrip = true;
> +
> +  # This repo has a private submodule "e" which fetchgit cannot handle

It seems the commit you were using (`df6caeae7d90e520478244d583cd9e60d924fb32`) is not the commit ID for the tag 2.4.0. So, maybe there is a diff between the deps you genreated and the soruce code you are using.
- You can fetch an archive for a particular commit ID on github or
- Set this attribute: https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/default.nix#L16 or
- Generate deps by checking out tag 2.4.0
