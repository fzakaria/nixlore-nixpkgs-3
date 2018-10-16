From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpatch doesn't notice changes to other arguments
Date: Tue, 16 Oct 2018 14:40:19 +0000
Message-ID: <48567.c430263962@nixpkgs.nixlore.dev>
In-Reply-To: <48567@nixpkgs.nixlore.dev>
References: <48567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48567#issuecomment-430263962
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the lack of error is just one example of how this can break down; the following workflow is also completely broken:

* Run derivation with wrong SHA, see error mentioning correct SHA
* Copy correct SHA into derivation as
* Do build
* Change `includes = ["Cabal/*"];` to `includes = ["cabal-install/*"];` (this changes the patch substantially)
* Observe nix produce same output as before!
