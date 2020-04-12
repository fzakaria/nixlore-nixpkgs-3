From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osu-lazer: init at 2020.714.0
Date: Sun, 12 Apr 2020 07:02:26 +0000
Message-ID: <85021.rc407156698@nixpkgs.nixlore.dev>
In-Reply-To: <85021.rc407130848@nixpkgs.nixlore.dev>
References: <85021@nixpkgs.nixlore.dev> <85021.rc407130848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85021#discussion_r407156698
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/osu/default.nix b/pkgs/games/osu/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    export LD_LIBRARY_PATH="$LD_LIBRARY_PATH''${LD_LIBRARY_PATH:+:}${icu}/lib"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Rhythm is just a click away";
> +    homepage = "https://osu.ppy.sh";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ oxalicc ];

Oops, it's not evaluated when building. :(
