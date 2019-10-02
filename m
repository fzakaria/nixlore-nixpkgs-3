From: "prolineserver" <prolineserver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incorrect hostname --fqdn
Date: Wed, 02 Oct 2019 18:49:53 +0000
Message-ID: <10183.c537629621@nixpkgs.nixlore.dev>
In-Reply-To: <10183@nixpkgs.nixlore.dev>
References: <10183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10183#issuecomment-537629621
X-GitHub-Login: prolineserver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The suggested workarounds didn't fully work out for me. In order to get ssh with kerberos authentication with GSSAPIAuthentication and a krb5.keytab working, the order in the hosts file seems to be important: the fqdn needs to be first, neither hostname nor localhost. Otherwise I'll get an sshd error `No key table entry found matching host/localhost@`. I finally ended up with
```
{ config, pkgs, lib, ... }:
{
    networking.hosts =
    {
      "127.0.1.1" = lib.mkForce [ "${hostName}.${domain}" "${hostName}"];
      "::1" = lib.mkForce ["${hostName}.${domain}" "${hostName}" "localhost"];
    };
}
```
