From: "MichelV69" <MichelV69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etcd not init etcd.pem with services.kubernetes.roles master
Date: Tue, 16 Jul 2024 14:04:31 +0000
Message-ID: <59364.c2230981889@nixpkgs.nixlore.dev>
In-Reply-To: <59364@nixpkgs.nixlore.dev>
References: <59364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59364#issuecomment-2230981889
X-GitHub-Login: MichelV69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In general, the whole of kubernetes in nixos could use some love, contributions welcome :p

I've  been making some notes based on rumaging source code.  

Current progress is at https://github.com/MichelV69/nixos/blob/main/kubernetes.nix ... in specific, the 

`apiserver.extraSANs` option is crucial to progress, as is `pki.cfsslAPIExtraSANs` 

... additionally, I think a lot of this would be much easier with a prequisite for an LB'd FQDN to exist in advance of set up.

Unfortunately, I haven't had time to fight with it in the past couple of weeks. I'll update as I struggle with it.
