From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/synapse-bt: init
Date: Sat, 13 Jul 2019 01:05:18 +0000
Message-ID: <63916.c511074176@nixpkgs.nixlore.dev>
In-Reply-To: <63916@nixpkgs.nixlore.dev>
References: <63916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63916#issuecomment-511074176
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah, the problem is the type of the option. `types.attrs` doesn't do the merging and defaulting stuff properly. This is why types for e.g. JSON are necessary as described [here](https://github.com/Infinisil/rfcs/blob/config-option/rfcs/0042-config-option.md#configuration-types). So for now you can't have nested `mkDefault`'s
