From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 2.4 -> 2.4.2
Date: Fri, 09 Mar 2018 22:24:10 +0000
Message-ID: <36691.c371962572@nixpkgs.nixlore.dev>
In-Reply-To: <36691@nixpkgs.nixlore.dev>
References: <36691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36691#issuecomment-371962572
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks image building as mnt/container is not owned by root:

`Singularity: mount (U=0,P=3105)> Root must own container mount directory: /nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/var/singularity/mnt/container

ERROR  : Root must own container mount directory: /nix/store/64n6qi39xvh6jvi7qzpkfxpq1d57xw45-singularity-2.4.2/var/singularity/mnt/container
Singularity: mount (U=0,P=3105)> Retval = 255

ABORT  : Retval = 255
`
