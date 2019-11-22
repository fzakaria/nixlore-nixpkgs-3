From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn: update-resolve-conf.sh not found
Date: Fri, 22 Nov 2019 00:45:04 +0000
Message-ID: <73822.c557337197@nixpkgs.nixlore.dev>
In-Reply-To: <73822@nixpkgs.nixlore.dev>
References: <73822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73822#issuecomment-557337197
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi again,

I will leave the question of whether adding a somewhat impure link to `/etc` from the package is a good idea or not aside.

But I'd like to note that the following:
> [...]
> `environment.etc.openvpn.source = pkgs.update-resolv-conf;`
> 
> but currently this command is creating:
> the following path: /etc/openvpn/libexec/openvpn

Can be addressed by doing something like:

```
environment.etc."openvpn/update-resolv-conf".source = "${pkgs.update-resolv-conf}/libexec/openvpn/update-resolv-conf";
```
