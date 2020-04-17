From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat: rewrite module
Date: Fri, 17 Apr 2020 00:05:47 +0000
Message-ID: <84377.rc409917670@nixpkgs.nixlore.dev>
In-Reply-To: <84377.patch.0f80afbc1e98@nixpkgs.nixlore.dev>
References: <84377@nixpkgs.nixlore.dev> <84377.patch.0f80afbc1e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84377#discussion_r409917670
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/tomcat/default.nix b/nixos/modules/services/web-servers/tomcat/default.nix
> @@ -0,0 +1,480 @@
> [...]
> +
> +    org.apache.catalina.core.ContainerBase.[Catalina].[localhost].[/host-manager].level = INFO
> +    org.apache.catalina.core.ContainerBase.[Catalina].[localhost].[/host-manager].handlers = java.util.logging.ConsoleHandler
> +  '';
> +in
> +{
> +  meta = {
> +    maintainers = with maintainers; [ danbst ];

this can be removed, I no longer maintain Tomcat installations.
