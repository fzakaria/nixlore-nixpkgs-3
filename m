From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legit: init at 1.2.0
Date: Sun, 23 Feb 2020 19:01:00 +0000
Message-ID: <75129.rc383029591@nixpkgs.nixlore.dev>
In-Reply-To: <75129.rc383021852@nixpkgs.nixlore.dev>
References: <75129@nixpkgs.nixlore.dev> <75129.rc383021852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75129#discussion_r383029591
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/legit/default.nix b/pkgs/applications/version-management/git-and-tools/legit/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  # Prevent tests from trying to create configuration in /homeless-shelter.
> +  preCheck = ''
> +    export HOME=$PWD/test-home
> +  '';
> +
> +  meta = with lib; {
> +    homepage = https://github.com/frostming/legit;

Is there a good reason to start quoting urls? This doesn't seem typical.
