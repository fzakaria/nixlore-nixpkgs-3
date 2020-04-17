From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/httpd: modernize module standards
Date: Fri, 17 Apr 2020 00:08:06 +0000
Message-ID: <85043.rc409918343@nixpkgs.nixlore.dev>
In-Reply-To: <85043.patch.d0de9702795d@nixpkgs.nixlore.dev>
References: <85043@nixpkgs.nixlore.dev> <85043.patch.d0de9702795d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85043#discussion_r409918343
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -453,15 +454,21 @@ in
> [...]
> -          User account under which httpd runs.
> +          User account under which httpd children processes run.
> +
> +          If you require the main httpd process to run as
> +          <literal>root</literal> add the following configuration:
> +            <programlisting>
> +systemd.services.httpd.serviceConfig.User = lib.mkForce "root";
> +            </programlisting>

```suggestion
          <programlisting>
          systemd.services.httpd.serviceConfig.User = lib.mkForce "root";
          </programlisting>
```
