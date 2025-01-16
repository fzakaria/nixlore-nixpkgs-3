From: "XA21X" <XA21X@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_mounting_NFS_=E2=80=93_unit_rpcstatd.service_not_found?=
Date: Thu, 16 Jan 2025 05:01:55 +0000
Message-ID: <76671.c2594541835@nixpkgs.nixlore.dev>
In-Reply-To: <76671@nixpkgs.nixlore.dev>
References: <76671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76671#issuecomment-2594541835
X-GitHub-Login: XA21X
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that adding `boot.supportedFilesystems = [ "nfs" ];` is sufficient. 👍 

https://github.com/NixOS/nixpkgs/blob/fa4acf2cd577405bbfee72aaff47b5d744120ded/nixos/modules/tasks/filesystems/nfs.nix#L210

I just hit this trying to mount a NFS volume from k8s. Thanks all.
