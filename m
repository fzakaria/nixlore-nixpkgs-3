From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlint: init at 0.1.7
Date: Wed, 13 Jun 2018 07:44:38 +0000
Message-ID: <41901.rc194983481@nixpkgs.nixlore.dev>
In-Reply-To: <41901.patch.5fb615d99003@nixpkgs.nixlore.dev>
References: <41901@nixpkgs.nixlore.dev> <41901.patch.5fb615d99003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41901#discussion_r194983481
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sqlint/default.nix b/pkgs/development/tools/sqlint/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +bundlerApp {
> +  pname = "sqlint";
> +  gemdir = ./.;
> +  exes = [ "sqlint" ];
> +
> +  gemConfig = {
> +    pg_query = attrs: {
> +      NIX_SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";

What is this for?
