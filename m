From: "zot" <zot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL peer certificate or SSH remote key was not OK (60)
Date: Wed, 06 Apr 2022 10:20:52 +0000
Message-ID: <70939.c1090102896@nixpkgs.nixlore.dev>
In-Reply-To: <70939@nixpkgs.nixlore.dev>
References: <70939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70939#issuecomment-1090102896
X-GitHub-Login: zot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this error with nix 2.7.0. The above fix https://github.com/NixOS/nixpkgs/issues/70939#issuecomment-541267840 worked for me (regression, maybe?):

> If I modify the `nix-daemon.service` systemd unit to include the following (`systemctl edit nix-daemon.service`), then it works!
> 
> ```ini
> [Service]
> Environment="NIX_SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt"
> ```
