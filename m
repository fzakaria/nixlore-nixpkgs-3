From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Rudimentary documentation for Subversion-inside-Apache HTTP.
Date: Sat, 31 Oct 2020 01:31:19 +0000
Message-ID: <78168.rc515439920@nixpkgs.nixlore.dev>
In-Reply-To: <78168.patch.aaad9fd0daad@nixpkgs.nixlore.dev>
References: <78168@nixpkgs.nixlore.dev> <78168.patch.aaad9fd0daad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78168#discussion_r515439920
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/subversion.xml b/nixos/doc/manual/configuration/subversion.xml
> @@ -0,0 +1,133 @@
> [...]
> +   xlink:href="http://svnbook.red-bean.com/en/1.7/svn-book.html#svn.serverconfig.httpd">the
> +   appropriate section of the Subversion book</link>.
> +   </para>
> +
> +   <para>To configure, include in
> +   <literal>/etc/nixos/configuration.nix</literal> code to activate
> +   Apache HTTP, setting <literal>services.httpd.adminAddr</literal>
> +   and <literal>services.httpd.documentRoot</literal> appropriately:

This changed with NixOS `20.03` (IIRC).
```suggestion
   and <literal>services.httpd."svn.example.com".documentRoot</literal> appropriately:
```
You must specify a virtual host now.
