From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edb: init at 1.3.0
Date: Fri, 28 Aug 2020 19:33:07 +0000
Message-ID: <58962.rc479497262@nixpkgs.nixlore.dev>
In-Reply-To: <58962.rc478583522@nixpkgs.nixlore.dev>
References: <58962@nixpkgs.nixlore.dev> <58962.rc478583522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58962#discussion_r479497262
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/edb/default.nix b/pkgs/development/tools/misc/edb/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Cross platform AArch32/x86/x86-64 debugger";
> +    homepage = "https://github.com/eteran/edb-debugger";
> +    license = licenses.gpl2;
> +    maintainers = with maintainers; [ lihop ];
> +    platforms = platforms.linux;

grep suggests `platforms = ["x86_64-linux" "i686-linux"];`
