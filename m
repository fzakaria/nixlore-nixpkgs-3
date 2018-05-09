From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yrd: init at 0.5.3
Date: Wed, 09 May 2018 07:09:28 +0000
Message-ID: <40166.rc186948579@nixpkgs.nixlore.dev>
In-Reply-To: <40166.patch.82550c639ea8@nixpkgs.nixlore.dev>
References: <40166@nixpkgs.nixlore.dev> <40166.patch.82550c639ea8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40166#discussion_r186948579
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/yrd/default.nix b/pkgs/tools/networking/yrd/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Cjdns swiss army knife";
> +    maintainers = with maintainers; [ akru ];
> +    platforms = platforms.linux;
> +
> +    homepage = https://github.com/kpcyrd/yrd;
> +    inherit version;

I don't think this is common attribute of `meta`. Could you check and remove it?
