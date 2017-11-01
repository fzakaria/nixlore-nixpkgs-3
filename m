From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS EBS AMI has a default root filesystem size that's uncomfortably small
Date: Wed, 01 Nov 2017 20:27:04 +0000
Message-ID: <22211.c341231769@nixpkgs.nixlore.dev>
In-Reply-To: <22211@nixpkgs.nixlore.dev>
References: <22211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22211#issuecomment-341231769
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin @Mic92 fixups are only necessary in the initrd where busybox versions of `awk` and `sed` are not good enough for `growpart`. `dontBuild` is there just because the old `buildPhase` was deleted and there is no Makefile.

@chris-martin Thanks to #30018, you should be able to install `cloud-utils` and use its `grawpart` without installing `gnused` beforehand.
