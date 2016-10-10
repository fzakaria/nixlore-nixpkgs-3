From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add atlassian software packages and modules (confluence, crowd, jira)
Date: Mon, 10 Oct 2016 03:27:33 +0000
Message-ID: <19386.rc82541156@nixpkgs.nixlore.dev>
In-Reply-To: <19386.rc82529022@nixpkgs.nixlore.dev>
References: <19386@nixpkgs.nixlore.dev> <19386.rc82529022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19386#discussion_r82541156
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlassian/confluence.nix b/nixos/modules/services/web-apps/atlassian/confluence.nix
> @@ -0,0 +1,143 @@
> [...]
> +
> +      path = [ cfg.jrePackage ];
> +
> +      environment = {
> +        CONF_USER = cfg.user;
> +        JAVA_HOME = "${cfg.jrePackage}";
> +        CATALINA_OPTS = concatStringsSep " " (cfg.catalinaOptions ++ [
> +          #"-Djavax.net.ssl.trustStore=${cfg.home}/cacerts"

Thanks. Just some leftovers from testing when Oracle JDK didn't have the DST Root CA for Let's Encrypt in their trust store. Will remove before merging.
