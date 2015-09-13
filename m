From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 14:01:36 +0000
Message-ID: <9840.c139879189@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139879189
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe that system libGL should load system libs for its own use, not our libs (therefore I believe your approach is wrong).

@vcunat How can we make that happen? The Nix ld.so does not look in the default system paths, and the host libGL doesn't have any RPATHs set. I thought we could `patchelf` the system libGL to add the default system paths, but that doesn't help (as indicated above). If we set LD_LIBRARY_PATH to the default system paths, then _all_ the dependencies will come from the host system, not just libGL's dependencies.
