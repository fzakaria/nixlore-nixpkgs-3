From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "cudatoolkit: Move libcudart to a separate output"
Date: Fri, 29 Sep 2017 10:11:12 +0000
Message-ID: <29920.c333088144@nixpkgs.nixlore.dev>
In-Reply-To: <29920@nixpkgs.nixlore.dev>
References: <29920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29920#issuecomment-333088144
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the rpath set in tensorflow's postFixup phase should be changed from `cudatoolkit` to `cudatoolkit.lib` (or maybe `cudatoolkit.lib cudatoolkit`, in case it's using other libraries from cudatoolkit - but in that case maybe those should be moved to lib as well).
