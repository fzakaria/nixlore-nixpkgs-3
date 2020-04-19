From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: Rudimentary documentation for Subversion-inside-Apache HTTP.
Date: Sun, 19 Apr 2020 11:13:27 +0000
Message-ID: <78168.rc410880093@nixpkgs.nixlore.dev>
In-Reply-To: <78168.patch.aaad9fd0daad@nixpkgs.nixlore.dev>
References: <78168@nixpkgs.nixlore.dev> <78168.patch.aaad9fd0daad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78168#discussion_r410880093
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/subversion.xml b/nixos/doc/manual/configuration/subversion.xml
> @@ -0,0 +1,135 @@
> [...]
> +    <para>
> +<programlisting>
> +services.httpd.extraModules = [
> +    # note that order is *super* important here
> +    { name = "dav_svn"; path = "${pkgs.apacheHttpdPackages.subversion}/modules/mod_dav_svn.so"; }
> +    { name = "authz_svn"; path = "${pkgs.apacheHttpdPackages.subversion}/modules/mod_authz_svn.so"; }
> +  ];
> +  services.httpd.virtualHosts = [

This will also need to be updated to reflect changes in `20.03`.
