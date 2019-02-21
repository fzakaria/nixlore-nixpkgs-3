From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dasht: init at v2.3.0
Date: Thu, 21 Feb 2019 11:47:23 +0000
Message-ID: <56099.rc258893337@nixpkgs.nixlore.dev>
In-Reply-To: <56099.patch.6490466c7dcc@nixpkgs.nixlore.dev>
References: <56099@nixpkgs.nixlore.dev> <56099.patch.6490466c7dcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56099#discussion_r258893337
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dasht/default.nix b/pkgs/tools/misc/dasht/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Search API docs offline, in terminal or browser";
> +    homepage    = https://sunaku.github.io/dasht/man;
> +    license     = stdenv.lib.licenses.isc;
> +    platforms   = stdenv.lib.platforms.linux; #cannot test other

I think we can assume unix here
```suggestion
    platforms   = stdenv.lib.platforms.unix; #cannot test other
```
