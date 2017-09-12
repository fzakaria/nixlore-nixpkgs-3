From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC/RDY] kernelmptcp: 0.91.3 -> 0.92.1
Date: Tue, 12 Sep 2017 12:40:53 +0000
Message-ID: <29226.c328840380@nixpkgs.nixlore.dev>
In-Reply-To: <29226@nixpkgs.nixlore.dev>
References: <29226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29226#issuecomment-328840380
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @teto,

Thank you for pinging me. I lost interest on this because seemingly nobody was using it. I am glad to be wrong :-).

To update the mptcp kernel, you need to mimic the corresponding kernel in nixpkgs. linux 4.4 was recently removed, so you have to copy it from git history at https://github.com/NixOS/nixpkgs/blob/991745046f51d95411436b02822e0daabf5246cc/pkgs/top-level/all-packages.nix?utf8=%E2%9C%93#L12089-L12100 and also resurrect the related patches.
In this case, mptcp 92.1 is a 4.4.83 kernel as per https://github.com/multipath-tcp/mptcp/blob/v0.92.1/Makefile#L1-L3. You also need to update the `modDirVersion` and `branch` accordingly.

In your case I guess the meta.branch attribute was missing. That one is used in picking the right config options in https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/kernel/common-config.nix.
