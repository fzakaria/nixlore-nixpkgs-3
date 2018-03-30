From: "shosti" <shosti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `host` fails on 18.03
Date: Fri, 30 Mar 2018 15:40:02 +0000
Message-ID: <38072.c377552287@nixpkgs.nixlore.dev>
In-Reply-To: <38072@nixpkgs.nixlore.dev>
References: <38072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38072#issuecomment-377552287
X-GitHub-Login: shosti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill :

```
[shosti@drogo:~]$ host -V
host 9.12.0

[shosti@drogo:~]$ readlink -f $(which host)
/nix/store/4r5nqfpj0isp7g9f3dxz83kxn07485yy-bind-9.12.0-host/bin/host

[shosti@drogo:~]$ nix run -f channel:nixos-18.03 host -c host -t a google.com
[10.3 MiB DL]
host: parse of /etc/resolv.conf failed

[shosti@drogo:~]$ nix run -f channel:nixos-unstable host -c host -t a google.com
[6 copied (28.9 MiB), 18.6 MiB DL]
host: parse of /etc/resolv.conf failed
```
