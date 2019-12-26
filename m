From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/docker: explicitly load kernel modules
Date: Thu, 26 Dec 2019 05:54:38 +0000
Message-ID: <76487.c568978806@nixpkgs.nixlore.dev>
In-Reply-To: <76487@nixpkgs.nixlore.dev>
References: <76487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76487#issuecomment-568978806
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it may be that `veth` is not the only one needed. For example, `bridge`, `tun` may also be required.

systemd-nspawn containers also have list of preloaded modules: https://github.com/NixOS/nixpkgs/blob/release-19.09/nixos/modules/virtualisation/containers.nix#L828-L833
