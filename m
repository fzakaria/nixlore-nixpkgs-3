From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: add missing systemd restart options
Date: Thu, 21 Feb 2019 15:27:48 +0000
Message-ID: <56152.c466042142@nixpkgs.nixlore.dev>
In-Reply-To: <56152@nixpkgs.nixlore.dev>
References: <56152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56152#issuecomment-466042142
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz @adamtulinius for the record, this is why they're restarted: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/cluster/kubernetes/scheduler.nix#L88 .. 

Certmgr will restart dependent services once their certificate(s) are issued/renewed. I guess we were "lucky", that the scheduler and proxy didn't fail _after_ the certs were issued. In that case nothing would have restarted them. Same issue when `easyCerts = false` and certmgr is disabled. :-)
