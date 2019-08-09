From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build bazel on non-NixOS
Date: Fri, 09 Aug 2019 18:54:11 +0000
Message-ID: <66311.c520027238@nixpkgs.nixlore.dev>
In-Reply-To: <66311@nixpkgs.nixlore.dev>
References: <66311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66311#issuecomment-520027238
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Your suggestion actually helped - I created an overlay to add USER attribute to bazel derivation and it succeeded. But now it looks like any derivation that wants to use this new bazel (in my case tensorflow-gpu) seems to want this attribute as well (because bazel wants it). Is there any way to make it global or to make bazel remember it?
