From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] grsecurity improvements
Date: Tue, 18 Feb 2014 06:54:46 +0000
Message-ID: <1187.c35357478@nixpkgs.nixlore.dev>
In-Reply-To: <1187@nixpkgs.nixlore.dev>
References: <1187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1187#issuecomment-35357478
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa: only the libGL found in /run/opengl-drivers\* is ever used, and that symlink often differs from what's the original linkage. I suggest we only change that one and the one in build deps can be in any state (e.g. marked, slow one). I'll do this change after I get some time to review the rest and merge it.
