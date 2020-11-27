From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scala-runners: init at 0c0b369
Date: Fri, 27 Nov 2020 09:17:13 +0000
Message-ID: <84068.rc531473741@nixpkgs.nixlore.dev>
In-Reply-To: <84068.patch.1547fedce04c@nixpkgs.nixlore.dev>
References: <84068@nixpkgs.nixlore.dev> <84068.patch.1547fedce04c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84068#discussion_r531473741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/scala-runners/default.nix b/pkgs/development/compilers/scala-runners/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  inherit name;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/${owner}/${name}";
> +    description = "An alternative implementation of the Scala distribution's runners";
> +    license = licenses.asl20;
> +    platforms = platforms.all;
> +    maintainers = [ maintainers.hrhino ];

```suggestion
    maintainers = with maintainers; [ hrhino ];
```
