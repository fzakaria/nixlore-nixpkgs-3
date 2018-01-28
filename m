From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: added missing systemd controls
Date: Sun, 28 Jan 2018 00:07:07 +0000
Message-ID: <34331.c361026462@nixpkgs.nixlore.dev>
In-Reply-To: <34331@nixpkgs.nixlore.dev>
References: <34331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34331#issuecomment-361026462
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc me as openssh maintainer
@netixx can you provide more details about your sshd setup? My main questions are if you are using socket activation or not, and what you have configured your listenAddresses as. If we are using socket activation, I believe we shouldn't need this. If not, I believe we still shouldn't need this if binding to a loopback (localhost) address or 0.0.0.0, but I can see this being needed if specific interfaces are configured.
I'll try to do some more research on my end as well.
