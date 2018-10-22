From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: extend documentation on nginx
Date: Mon, 22 Oct 2018 15:07:15 +0000
Message-ID: <48041.rc227016470@nixpkgs.nixlore.dev>
In-Reply-To: <48041.rc223446138@nixpkgs.nixlore.dev>
References: <48041@nixpkgs.nixlore.dev> <48041.rc223446138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48041#discussion_r227016470
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -70,7 +70,15 @@ in {
> [...]
> -    nginx.enable = mkEnableOption "nginx vhost management";
> +    nginx.enable = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Enable nginx vhost management.
> +        Further nginx configuration can be done by adapting <literal>nginx.virtualHosts.&lt;name&gt;</literal>.
> +        See <link xlink:href="https://nixos.org/nixos/options.html#nginx.virtualhosts.%3Cname%3E"/> for further information.

>
>
> this can be achieved with `<xref linked="<id-of-chapter-to-link>" />`

How can I find the ID of chapter ?
