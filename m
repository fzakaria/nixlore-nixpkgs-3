From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] manual: add "declarative package management" section
Date: Sun, 21 May 2017 20:11:07 +0000
Message-ID: <25955.rc117641494@nixpkgs.nixlore.dev>
In-Reply-To: <25955.patch.0bbbdfbc528e@nixpkgs.nixlore.dev>
References: <25955@nixpkgs.nixlore.dev> <25955.patch.0bbbdfbc528e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25955#discussion_r117641494
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/configuration.xml b/doc/configuration.xml
> @@ -243,5 +243,218 @@ set of packages.
> [...]
> +    myPackages = pkgs.buildEnv {
> +      name = "my-packages";
> +      paths = [
> +        (runCommand "profile" {} ''
> +mkdir -p $out/etc/profile.d
> +cp ${myProfile} $out/etc/profile.d/my-profile.sh
> +        '')
> +        aspell

I think it might be better to stick to 2 or 3 packages for the examples.
