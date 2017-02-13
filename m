From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openafs: Refactor and introduce server module
Date: Mon, 13 Feb 2017 21:45:50 +0000
Message-ID: <17106.rc100906470@nixpkgs.nixlore.dev>
In-Reply-To: <17106.rc100707937@nixpkgs.nixlore.dev>
References: <17106@nixpkgs.nixlore.dev> <17106.rc100707937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17106#discussion_r100906470
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs-server.nix b/nixos/modules/services/network-filesystems/openafs-server.nix
> @@ -0,0 +1,119 @@
> [...]
> +    systemd.services = {
> +      openafs-server = {
> +        description = "OpenAFS server";
> +        after = [ "syslog.target" "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        unitConfig = {
> +          ConditionFileNotEmpty = [ "|/etc/openafs/server/rxkad.keytab"
> +                                    "|/etc/openafs/server/KeyFile" ];

As the names suggest these are key files, which is kerberos terminology for an equivalent of a password stored in a file. You can set up a kerberos server. For a kerberos realm EXAMPLE.COM you create a principal (equiv. to a login) named afs/example.com@EXAMPLE.COM in kerberos with a random password. `kadmin.local addprinc -randkey afs/example.com@EXAMPLE.COM`. And export it with `kadmin.local ktadd -k /etc/openafs/server/rxkad.keytab afs/example.com@EXAMPLE.COM`. I am not sure about the exact syntax but along these lines... The lowercase example.com is the AFS cell. After storing that the afs server should be able to start. (You need a set up and running kerberos server, still)
