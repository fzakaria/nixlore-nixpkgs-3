From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Wed, 18 Mar 2015 10:09:29 +0000
Message-ID: <3594.c82867339@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-82867339
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So with a commit of 6 days ago 0bc51eacd9de4 (because of binary cache) I can reproduce the problem with hydra-eval-jobs. But I don't think it's something related to node packages, honestly. Node packages were evaluated just fine. The fact that's the commit where hydra stopped evaluating, is not a 1:1 indication it's a node packages problem. @iElectric you wasn't very clear, were you able to evaluate the jobset after reverting the commits, while you weren't before?

Here it stopped when evaluating tests, right after the i3wm test. The problem is just it needs more ram nowadays, I believe. Nothing related to node packages. E.g. the evaluation hit 7.9gb of ram out of 8gb for a long time, so the GC was a lot aggressive on keeping below the max ram. At some point however it just needed more ram, wasn't there, and stopped. That's it, at least what I observed.
