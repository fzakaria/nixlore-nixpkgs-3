From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Mon, 10 Sep 2018 18:42:52 +0000
Message-ID: <38991.c420018223@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-420018223
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just `en_US.UTF-8` is only 1.7 MiB, so that approach really seems appealing to me over long term (`glibc` has 26 MiB), but:
- combining with env-var locale archives might be tricky, and
- this in principle can't help all those binaries that people already have on their systems.
