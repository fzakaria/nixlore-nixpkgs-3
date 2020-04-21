From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nginx: use sandboxing mode
Date: Tue, 21 Apr 2020 10:13:48 +0000
Message-ID: <85567.rc412056663@nixpkgs.nixlore.dev>
In-Reply-To: <85567.rc411474544@nixpkgs.nixlore.dev>
References: <85567@nixpkgs.nixlore.dev> <85567.rc411474544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85567#discussion_r412056663
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -212,7 +212,20 @@ environment.systemPackages = [
> [...]
> +     <para>
> +       Now nginx web server started in sandbox mode. By default, recording is
> +       allowed in <literal>/var/spool/nginx</literal>. To allow writing to other folders,
> +       use <literal>systemd.services.nginx.serviceConfig.ReadWritePaths</literal>
> +       <programlisting>
> +systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
> +       </programlisting>
> +       Breaks the nginx lua and pagespeed modules. To correct work need disable <literal>MemoryDenyWriteExecute</literal>

@flokli simple worked variant 
```
  nixpkgs.overlays = [
    (self: super: {
      php = pkgs.php72;
      phpPackages = pkgs.php72Packages;
      nginx = super.nginx.override {
        withDebug = false;
        withStream = false;
        withMail = false;
        modules = [
          pkgs.nginxModules.lua
        ];
      };
    })
  ];
```
and
```
MemoryDenyWriteExecute = (if pkgs.nginx.modules == [ pkgs.nginxModules.lua ] then false else true);
```
If change to 
```
        modules = [
          pkgs.nginxModules.lua
          pkgs.nginxModules.rtmp
        ];
```
Not worked.
What other method is there?
