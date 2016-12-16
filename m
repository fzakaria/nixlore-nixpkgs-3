From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 16 Dec 2016 12:56:55 +0000
Message-ID: <21150.rc92807138@nixpkgs.nixlore.dev>
In-Reply-To: <21150.patch.c438b8187f33@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev> <21150.patch.c438b8187f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#discussion_r92807138
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sssd/default.nix b/pkgs/os-specific/linux/sssd/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    rm -rf "$out"/run
> +    rm -rf "$out"/rc.d
> +    rm -f "$out"/modules/ldb/memberof.la
> +    find "$out" -depth -type d -exec rmdir --ignore-fail-on-non-empty {} \;
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    inherit version;

`meta.version` is not needed.
