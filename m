From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modsecurity: 2.9.0 -> 2.9.2
Date: Fri, 13 Oct 2017 19:27:29 +0000
Message-ID: <30349.rc144638769@nixpkgs.nixlore.dev>
In-Reply-To: <30349.rc144636916@nixpkgs.nixlore.dev>
References: <30349@nixpkgs.nixlore.dev> <30349.rc144636916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30349#discussion_r144638769
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/modsecurity/default.nix b/pkgs/tools/security/modsecurity/default.nix
> @@ -1,35 +1,43 @@
> [...]
> +    --enable-static
> +    --with-curl=${curl.dev}
> +    --with-apxs=${apacheHttpd.dev}/bin/apxs
> +    --with-pcre=${pcre.dev}
> +    --with-apr=${apr.dev}
> +    --with-apu=${aprutil.dev}/bin/apu-1-config
> +    --with-libxml=${libxml2.dev}
> +    --with-lua=${luaValue}

I think these are the lines: https://github.com/SpiderLabs/ModSecurity/blob/master/build/find_lua.m4#L27-L28
