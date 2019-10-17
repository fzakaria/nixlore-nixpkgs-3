From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Thu, 17 Oct 2019 18:32:05 +0000
Message-ID: <43795.c543304910@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-543304910
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mikelpr @shmish111 

Ah I see, so I guess some more `README` expansion is in order. I shall do that soon with another concrete example.

Until that's done, here are key points that may help you further:

* The [code in static-stack2nix-builder](https://github.com/nh2/static-haskell-nix/blob/ff7715e0e13fb3f615e64a8d8c2e43faa4429b0f/static-stack2nix-builder/default.nix#L45-L50) shows how you can import `survey/default.nix`, passing it `normalPkgs = your_modified_nixpkgs;`, and getting a nixpkgs that has static options layered on top.
* If you are trying to do static building for a serious nontrivial project (which it sounds like you do), I recommend you to give a full read to [the whole project](https://github.com/nh2/static-haskell-nix/blob/ff7715e0e13fb3f615e64a8d8c2e43faa4429b0f/survey/default.nix). It's ~1000 lines and has lots of comments, so it should be relatively easy
