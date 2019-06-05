From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-quick-stats: init at 2.0.8
Date: Wed, 05 Jun 2019 16:00:25 +0000
Message-ID: <62730.rc290816125@nixpkgs.nixlore.dev>
In-Reply-To: <62730.patch.8d1374bbe114@nixpkgs.nixlore.dev>
References: <62730@nixpkgs.nixlore.dev> <62730.patch.8d1374bbe114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62730#discussion_r290816125
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix b/pkgs/applications/version-management/git-and-tools/git-quick-stats/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +        wrapProgram $out/bin/git-quick-stats --prefix PATH : "${wrapperPath}"
> +    '';
> +
> +    meta = {
> +        description = "Git quick statistics is a simple and efficient way to access various statistics in git repository";
> +        homepage = https://github.com/arzzen/git-quick-stats;
> +        license = stdenv.lib.licenses.mit;
> +        platforms = with stdenv.lib.platforms; unix;

the `with` here seems unnecessary
