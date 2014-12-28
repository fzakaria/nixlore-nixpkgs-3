From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enableParallelBuilding should be enabled by default
Date: Sun, 28 Dec 2014 17:03:34 +0000
Message-ID: <5489.c68212687@nixpkgs.nixlore.dev>
In-Reply-To: <5489@nixpkgs.nixlore.dev>
References: <5489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5489#issuecomment-68212687
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that the speedup advantage we'd gain from this change isn't worth the effort we'd have to put into diagnosing and dealing with weird build errors: It's by no means easy to find builds that break, because these builds may work fine 9 out of 10 times, but fail the 10th time you run it, so we'd expose our users to strange failures that they probably cannot interpret, and when they report that error, we cannot reproduce or observe it on Hydra.
