From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many of our NixOS services run as root and shouldn't
Date: Mon, 12 Aug 2019 10:50:27 +0000
Message-ID: <11908.c520378022@nixpkgs.nixlore.dev>
In-Reply-To: <11908@nixpkgs.nixlore.dev>
References: <11908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11908#issuecomment-520378022
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj for the one-time www server case, have you tested whether something like

```shell
nix run nixpkgs.busybox -c systemd-run --uid=nobody \
   --property=AmbientCapabilities=CAP_NET_BIND_SERVICE -r httpd -p 80 -f
```

works?
