From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubelet service doesn't start on a system with swap
Date: Thu, 22 Nov 2018 02:12:22 +0000
Message-ID: <50443.c440891395@nixpkgs.nixlore.dev>
In-Reply-To: <50443@nixpkgs.nixlore.dev>
References: <50443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50443#issuecomment-440891395
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johanot 

you mean: `services.kubernetes.kubelet.extraOpts = "--fail-swap-on=false";`

(it's a string for some reason)
https://github.com/NixOS/nixpkgs/blob/21517c60d948106b53becc9bd26e893c13f1a58c/nixos/modules/services/cluster/kubernetes/default.nix#L479-L483

I think ideally this should be in the default configuration if we detect a swap device. This way, it would work out of the box.
