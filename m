From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudatoolkit: move libcu[...] to lib output
Date: Mon, 02 Oct 2017 15:11:17 +0000
Message-ID: <29925.c333564331@nixpkgs.nixlore.dev>
In-Reply-To: <29925@nixpkgs.nixlore.dev>
References: <29925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29925#issuecomment-333564331
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this makes the `.lib` output about a thousand times bigger (from ~416 KiB to 590 MiB), which is unfortunate for packages like opensubdiv/blender that only need libcudart.so. Maybe we need more granularity? (E.g. a separate output for `libcudart`.)
