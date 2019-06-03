From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Mon, 03 Jun 2019 14:47:52 +0000
Message-ID: <57947.c498288486@nixpkgs.nixlore.dev>
In-Reply-To: <57947@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#issuecomment-498288486
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If I understand correctly, the fixed output derivation avoids rebuilding the package if some of the dependencies (rpmextract or undmg) changes.

The reverse dependencies that are to change are not just `rpmextract` and `undmg`, it will be rebuilt on change of `stdenvNoCC`. I'm not sure how often it changes compared to `stdenv`, but that should probably be more often than the `mkl` updates.

~~Then if we are talking about a big download (as mentioned in https://github.com/NixOS/nixpkgs/pull/57947#discussion_r270669174) then using fixed output prevents Hydra from caching copies of the same files.~~
*edit:* since this package is unfree it is not built by Hydra nor does it go to cache
