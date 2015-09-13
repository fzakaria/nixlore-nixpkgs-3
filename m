From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 13:34:27 +0000
Message-ID: <9840.c139874315@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139874315
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that system libGL should load system libs for its own use, not our libs (therefore I believe your approach is wrong). The libGL itself has a fairly stable ABI &ndash; that's why games distributed in binary form do work over a wide range of GL versions and vendors.
