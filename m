From: "wiedzmin" <wiedzmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-quick-stats: init at 2.0.8
Date: Wed, 05 Jun 2019 16:33:56 +0000
Message-ID: <62730.rc290829750@nixpkgs.nixlore.dev>
In-Reply-To: <62730.rc290817139@nixpkgs.nixlore.dev>
References: <62730@nixpkgs.nixlore.dev> <62730.rc290817139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62730#discussion_r290829750
X-GitHub-Login: wiedzmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix b/pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +    fixupPhase = ''
> +        patchShebangs $out/bin
> +
> +        wrapProgram $out/bin/git-quick-stats --prefix PATH : "${wrapperPath}"
> +    '';
> +
> +    meta = {

Should I add myself as a package maintainer (in derivation AND maintainers-list.nix)?
