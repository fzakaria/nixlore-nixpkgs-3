From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn-auth-ldap: init at 2.0.3
Date: Thu, 12 Jul 2018 13:54:10 +0000
Message-ID: <31108.c404520089@nixpkgs.nixlore.dev>
In-Reply-To: <31108@nixpkgs.nixlore.dev>
References: <31108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31108#issuecomment-404520089
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I'm not running an OpenVPN server with LDAP authentication. I imagine you could use
```
services.openvpn.servers.my-server.config =
  builtins.replaceStrings [ "{openvpn-auth-ldap}" ] [ pkgs.openvpn-auth-ldap ]
    builtins.readFile ./my-server.ovpn;
```
and everything else is not specific to NixOS.
