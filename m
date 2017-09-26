From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow cannot find libcusolver.so.8.0
Date: Tue, 26 Sep 2017 12:09:03 +0000
Message-ID: <29798.c332177933@nixpkgs.nixlore.dev>
In-Reply-To: <29798@nixpkgs.nixlore.dev>
References: <29798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29798#issuecomment-332177933
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug is caused by bb1c9b027d343f2ce263496582d6b56af8af92e6 : "cudatoolkit: Move libcudart to a separate output". With comment: "This prevents opensubdiv (and thus blender) from having all of cudatoolkit in its closure."

@edolstra As the author of that commit, could you let me know how to re-include libcusolver (and perhaps the whole libcudart) in the closure of tensorflow? (In fact, from my naive point of view, it seems that bb1c9b027d343f2ce263496582d6b56af8af92e6 actually breaks cudatoolkit, so the fix may be in cudatoolkit, not tensorflow). Thanks in advance for your help!
