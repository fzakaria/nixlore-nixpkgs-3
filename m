From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinc: remove ordering dependency on network.target
Date: Sun, 13 Oct 2019 13:03:22 +0000
Message-ID: <60231.c541416737@nixpkgs.nixlore.dev>
In-Reply-To: <60231@nixpkgs.nixlore.dev>
References: <60231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60231#issuecomment-541416737
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me that did the trick:

```nix
systemd.services."tinc.${meshName}".after = [ "tinc.${meshName}-netdev.service" ];
```
