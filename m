From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Fri, 17 Aug 2018 17:49:43 +0000
Message-ID: <43133.rc210985010@nixpkgs.nixlore.dev>
In-Reply-To: <43133.patch.1917c7de875b@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.patch.1917c7de875b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r210985010
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsignond/wrapper.nix b/pkgs/development/libraries/gsignond/wrapper.nix
> @@ -14,5 +14,12 @@ symlinkJoin {
>    postBuild = ''
>      wrapProgram $out/bin/gsignond \
>        --set SSO_GPLUGINS_DIR "$out/lib/gsignond/gplugins"
> +
> +    rm $out/share/dbus-1/services/com.google.code.AccountsSSO.gSingleSignOn.service

Would not it be easier to sed the file?
