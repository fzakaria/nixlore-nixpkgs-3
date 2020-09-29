From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Review security of nixpkgs commit process
Date: Tue, 29 Sep 2020 19:45:04 +0000
Message-ID: <20836.c700945710@nixpkgs.nixlore.dev>
In-Reply-To: <20836@nixpkgs.nixlore.dev>
References: <20836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20836#issuecomment-700945710
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just throwing it in here:
`--filter=tree:0 --no-checkout`may help and `git name-rev --name-only $sha` is also way faster.
And maybe `git config remote.origin.fetch '+refs/pull/*:refs/remotes/origin/pull/*'` is needed (when not knowing the ref but searching for it).
