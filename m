From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SoftEther VPN is broken
Date: Thu, 22 Feb 2018 14:43:51 +0000
Message-ID: <32581.c367702180@nixpkgs.nixlore.dev>
In-Reply-To: <32581@nixpkgs.nixlore.dev>
References: <32581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32581#issuecomment-367702180
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko Yep it should be polished to be simpler. Something like this works
```nix
services.softether = {
  enable = true;
  vpnclient.enable = true;
};
```
Next
```bash
# does needed stateful dir initialization, otherwise only triggered by network.target
sudo systemctl start vpnclient
```
