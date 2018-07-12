From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvpn-auth-ldap: init at 2.0.3
Date: Thu, 12 Jul 2018 15:08:59 +0000
Message-ID: <31108.c404545821@nixpkgs.nixlore.dev>
In-Reply-To: <31108@nixpkgs.nixlore.dev>
References: <31108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31108#issuecomment-404545821
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this plugin in a docker image built by nix and deployed on kuberneted, but not with the nixos openvpn module.

Short summary:

In your openvpn config,
```
plugin ${pkgs.openvpn-auth-ldap}/lib/openvpn-auth-ldap.so /path/to/openvpn-ldap.conf
```
and in openvpn-ldap.conf, for a setup with recursive group membership expansion (this works with Active Directory, among others)
```
<LDAP>
  URL ldap://ldap.server.hostname.whatever.domain
  BindDN service-account@whatever.domain
  Password asldkfjalksjdfa
  FollowReferrals yes
  TLSEnable yes
  Timeout 15
</LDAP>
<Authorization>
  BaseDN OU=Users,DC=whatever,DC=domain
 SearchFilter (&(sAMAccountName=%u)(memberOf:1.2.840.113556.1.4.1941:=CN=some-group,OU=Groups,DC=whatever,DC=domain))
  RequireGroup false
</Authorization>
```
