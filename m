From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow extending lib with an overlay
Date: Mon, 10 Dec 2018 00:48:04 +0000
Message-ID: <51797.c445600949@nixpkgs.nixlore.dev>
In-Reply-To: <51797@nixpkgs.nixlore.dev>
References: <51797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51797#issuecomment-445600949
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You seem to misunderstand the workings of overlays. They are just a Nix language trick for which you can lookup the definition yourself. The way I use them will not lead to the configuration being evaluated twice, the configuration has no effect on the final lib at all.

With your last question you seemed to have missed the whole point of this PR. You seem solely focused on Nixpkgs (which reflects you thinking about overlays and suggested problems and solutions, etc.), while I was mostly focused on Nix/NixOS when making this PR, and this indeed made me miss the important argument you make about purity in Nixpkgs. I have some ideas on how to solve the purity issue and I will fix them, if not only for myself, and I will probably update this pull request to reflect this, but I will not be going to put a lot more effort in this, because of two reasons, 1) even if the purity issue is solved, and even though it is completely optional to use, there will remain people not liking the idea, so it is very unlikely to get merged anyway, and 2) like Eelco mentioned, there are going to big changes in the near future that might make all this work obsolete.

I had some other contributions lined up (outside Nix packages), but I am not going to bother, I do not feel like it is worth the effort of trying to get it through (now especially with the big changes ahead), so I will just keep them for local use for now.
