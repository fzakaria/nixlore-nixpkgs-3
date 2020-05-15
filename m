From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Fri, 15 May 2020 06:58:17 +0000
Message-ID: <61253.c629066012@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-629066012
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I fixed the imgaug issues. I think this is finally ready to merge! Verified working if cherry-picked onto 20.03.

Note that numpy is currently broken on master. But fixing that is outside the scope of this PR (I hope...).

Edit: forgot to mention, I figured out the hang. It's caused by an [unknown bug in OpenBLAS](https://github.com/AlexEMG/DeepLabCut/issues/637#issuecomment-605538672). Hang does not occur with MKL. It's occurs in a call to `np.dot`, and cannot be replicated with the inputs alone, and most tests work fine, so I don't want to force users not to use openblas.

Edit2: found a small issue, need to add wrapGapps, will push...
