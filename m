From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: remove redundant dependency on network.target
Date: Fri, 08 Nov 2019 18:03:07 +0000
Message-ID: <73061.c551930509@nixpkgs.nixlore.dev>
In-Reply-To: <73061@nixpkgs.nixlore.dev>
References: <73061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73061#issuecomment-551930509
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct work with this custom configuration
```
  systemd.services.samba-smbd = {
    wantedBy = [ "multi-user.target" ];
    after = [ "network.target" "samba-nmbd.service" ];
  };
```
I don’t know how to add it here
https://github.com/NixOS/nixpkgs/blob/a8b2e302c66f6e1c2186508aef58526976804ed3/nixos/modules/services/network-filesystems/samba.nix#L237-L246
