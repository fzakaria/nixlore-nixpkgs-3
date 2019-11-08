From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: remove redundant dependency on network.target
Date: Fri, 08 Nov 2019 17:08:26 +0000
Message-ID: <73061.c551911161@nixpkgs.nixlore.dev>
In-Reply-To: <73061@nixpkgs.nixlore.dev>
References: <73061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73061#issuecomment-551911161
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli this code https://github.com/NixOS/nixpkgs/blob/a8b2e302c66f6e1c2186508aef58526976804ed3/nixos/modules/services/network-filesystems/samba.nix#L232
already adds 

Results samba-smbd.service:
```
[Unit]
After=network.target network.target
Description=Samba Service Daemon smbd
PartOf=samba.target
X-Restart-Triggers=/nix/store/v15knwrimnswxs3xwfkbj380n40lqc86-smb.conf
```
