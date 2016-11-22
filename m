From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: S3 backed AMIs only have 2GB for root partition
Date: Tue, 22 Nov 2016 13:38:25 +0000
Message-ID: <20596.c262242394@nixpkgs.nixlore.dev>
In-Reply-To: <20596@nixpkgs.nixlore.dev>
References: <20596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20596#issuecomment-262242394
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ideas was that on instance-store instances, we can use the ephemeral disks as a unionfs on top of /nix and /var, so we don't need a lot of space for the root filesystem. However, many recent instance types don't have (much) ephemeral storage. So indeed you're better of using EBS.
