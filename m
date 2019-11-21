From: "pirboazo" <pirboazo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn: update-resolve-conf.sh not found
Date: Thu, 21 Nov 2019 16:57:48 +0000
Message-ID: <73822.c557176915@nixpkgs.nixlore.dev>
In-Reply-To: <73822@nixpkgs.nixlore.dev>
References: <73822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73822#issuecomment-557176915
X-GitHub-Login: pirboazo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @d-goldin,
 
I think there are two problems.

1. The link to /etc/openvpn
this can be easily bypassed by this command in configuration.nix

`
environment.etc.openvpn.source = pkgs.update-resolv-conf;
`

but currently this command is creating:
the following path: /etc/openvpn/libexec/openvpn


2. The presence of libexec/openvpn directories

A modification in the package like this one

```
installPhase = ''''.
    install -Dm555 update-resolv-conf.sh $out/update-resolv-conf
    install -Dm555 update-systemd-network.sh $out/update-systemd-network
    for i in $out/*; do
      wrapProgram $i --prefix PATH : ${binPath}
    done
  '';
```
would resolve the issue.

However, I don't see the impact on other applications.

ProtonVpn propose several > 550 configuration files, actually to use this file we must modify the path ( up and down)


Pierre

cc @abbradar as the maintainer
