From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: nginx support
Date: Tue, 25 May 2021 21:58:17 +0000
Message-ID: <84446.rc639234551@nixpkgs.nixlore.dev>
In-Reply-To: <84446.patch.d4eca42de4ce@nixpkgs.nixlore.dev>
References: <84446@nixpkgs.nixlore.dev> <84446.patch.d4eca42de4ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84446#discussion_r639234551
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -259,21 +264,49 @@ in
> [...]
> +
> +            Further apache2 configuration can be done by adapting <literal>services.httpd.virtualHosts.&lt;name&gt;</literal>.
> +            See <xref linkend="opt-services.httpd.virtualHosts"/> for further information.
> +          '';
> +        };
> +
> +      };
> +

```suggestion
default = {};
```
to allow evaluation without any wordpress options?
