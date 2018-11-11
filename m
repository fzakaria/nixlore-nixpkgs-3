From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud doesn't create the needed groups
Date: Sun, 11 Nov 2018 21:57:38 +0000
Message-ID: <48881.c437708776@nixpkgs.nixlore.dev>
In-Reply-To: <48881@nixpkgs.nixlore.dev>
References: <48881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48881#issuecomment-437708776
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto about that issue, you need to open port 80/443 in the firewall, see https://nixos.org/nixos/manual/index.html#sec-firewall :
```
networking.firewall.allowedTCPPorts = [ 80 443 ];
```
