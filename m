From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Tue, 30 Jul 2019 09:22:44 +0000
Message-ID: <56720.c516339562@nixpkgs.nixlore.dev>
In-Reply-To: <56720@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#issuecomment-516339562
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible that this breaks the manual?
```
<3>
<3>manual-combined.xml:4808: element xref: validity error : IDREF attribute linkend references an unknown ID "opt-xdg.portal.extraPortals"
<3>  4804    be installed. If you run GNOME, this will be handled automatically for you;
<3>  4805    in other cases, you will need to add something like the following to your
<3>  4806    <filename>configuration.nix</filename>:
<3>  4807  <programlisting>
<3>  4808    <xref linkend="opt-xdg.portal.extraPortals"/> = [ pkgs.xdg-desktop-portal-gtk ];
<3>  4809  </programlisting>
<3>  4810   </para>
<3>
<3>manual-combined.xml:3512: element link: validity error : IDREF attribute linkend references an unknown ID "opt-services.postgresql.ensureDatabases"
<3>  3508    };
<3>  3509
<3>  3510    services.postgresql = {
<3>  3511      <link linkend="opt-services.postgresql.enable">enable</link> = true;
<3>  3512      <link linkend="opt-services.postgresql.ensureDatabases">ensureDatabases</link> = [ "nextcloud" ];
<3>  3513      <link linkend="opt-services.postgresql.ensureUsers">ensureUsers</link> = [
<3>  3514       { name = "nextcloud";
<3>
<3>manual-combined.xml:3513: element link: validity error : IDREF attribute linkend references an unknown ID "opt-services.postgresql.ensureUsers"
<3>  3509
<3>  3510    services.postgresql = {
<3>  3511      <link linkend="opt-services.postgresql.enable">enable</link> = true;
<3>  3512      <link linkend="opt-services.postgresql.ensureDatabases">ensureDatabases</link> = [ "nextcloud" ];
<3>  3513      <link linkend="opt-services.postgresql.ensureUsers">ensureUsers</link> = [
<3>  3514       { name = "nextcloud";
<3>  3515         ensurePermissions."DATABASE nextcloud" = "ALL PRIVILEGES";
<3>
<3>manual-combined.xml fails to validate
<3>builder for '/nix/store/lnk75f0zrfzhs6bybb6xz64i5c1sy58x-nixos-manual-combined.drv' failed with exit code 3
```
