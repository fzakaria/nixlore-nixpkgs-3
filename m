From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endless sky: init at 0.9.4
Date: Sat, 10 Dec 2016 15:36:42 +0000
Message-ID: <21010.rc91837014@nixpkgs.nixlore.dev>
In-Reply-To: <21010.patch.bdfc6fd337e1@nixpkgs.nixlore.dev>
References: <21010@nixpkgs.nixlore.dev> <21010.patch.bdfc6fd337e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21010#discussion_r91837014
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/endless-sky/default.nix b/pkgs/games/endless-sky/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "A sandbox-style space exploration game similar to Elite, Escape Velocity, or Star Control";
> +    homepage = "https://endless-sky.github.io/";
> +    license = with licenses; [
> +      gpl3Plus cc-by-sa-30 cc-by-sa-40 publicDomain
> +    ];
> +    maintainers = with lib.maintainers; [ lheckemann ];

This should be without `lib.`: `with maintainers; [ lheckemann ]`

The `with stdenv.lib; {` above already introduced the stuff inside lib (including `maintainers`).
