From: "ariutta" <ariutta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: init at 0.1.7
Date: Fri, 15 Jun 2018 22:07:49 +0000
Message-ID: <41901.rc195872973@nixpkgs.nixlore.dev>
In-Reply-To: <41901.patch.5fb615d99003@nixpkgs.nixlore.dev>
References: <41901@nixpkgs.nixlore.dev> <41901.patch.5fb615d99003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41901#discussion_r195872973
X-GitHub-Login: ariutta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sqlint/default.nix b/pkgs/development/tools/sqlint/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +in bundlerApp {
> +  pname = "sqlint";
> +  gemdir = ./.;
> +  exes = [ "sqlint" ];
> +
> +  gemConfig = {
> +    pg_query = attrs: {
> +      #patches = [./dir.patch];

I tried adding a patch to at least see whether the working directory actually is `$out/${attrs.ruby.gemPath}/gems/pg_query-${pgQueryVersion}/ext/pg_query`, but the patch is unable to find `extconf.rb`.
