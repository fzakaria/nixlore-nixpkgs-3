From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] go: buildGoPackage: 1.8 -> 1.9
Date: Fri, 17 Nov 2017 14:34:41 +0000
Message-ID: <29173.c345259774@nixpkgs.nixlore.dev>
In-Reply-To: <29173@nixpkgs.nixlore.dev>
References: <29173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29173#issuecomment-345259774
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slight preference towards 1.9 because Terraform wants 1.9 and we reverted the commit that upgraded to the latest Terraform because `buildGoPackage` was on 1.8. But if we go with 1.8 I'd think it should probably be consistent across the two. In general it probably makes sense for the two attributes to automatically sync up (so `buildGoPackage` would be expressed in terms of `go` and thus automatically follow the same version)
