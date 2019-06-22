From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wordpress: create module to replace the httpd subservice
Date: Sat, 22 Jun 2019 10:41:09 +0000
Message-ID: <62175.rc296441853@nixpkgs.nixlore.dev>
In-Reply-To: <62175.patch.aa05aad47029@nixpkgs.nixlore.dev>
References: <62175@nixpkgs.nixlore.dev> <62175.patch.aa05aad47029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62175#discussion_r296441853
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -0,0 +1,363 @@
> [...]
> +            enableSSL = true;
> +            adminAddr = "webmaster@example.org";
> +            sslServerCert = "/var/lib/acme/wordpress.example.org/full.pem";
> +            sslServerKey = "/var/lib/acme/wordpress.example.org/key.pem";
> +          };
> +          description = ''
> +            Apache configuration can be done by adapting <literal>services.httpd.virtualHosts.&lt;name&gt;</literal>.
> +            See <xref linkend="opt-services.httpd.virtualHosts"/> for further information.

`<option></option>` is for these things, but not sure whether this makes it clickable. If not I think this should be fixed in the doc generation instead of locally like this.
