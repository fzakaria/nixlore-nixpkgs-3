From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.emacs: fx: do not set EDITOR = [ ]
Date: Mon, 23 Sep 2019 22:58:21 +0000
Message-ID: <69318.c534316902@nixpkgs.nixlore.dev>
In-Reply-To: <69318@nixpkgs.nixlore.dev>
References: <69318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69318#issuecomment-534316902
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you do so much Nix coding, please remember together that `mkIf` in `else` case  always assigns empty value `[ ]`. In purely functional languages the function while terminates (which also is referentially transparent), and as such - always must return something & since emptiness can not be grasped, hold or returned, if there is nothing to return - in that case language has an euphemism for returning emptiness, function returns the replacement of emptiness - it can be `""`, `{}`, `[]`, `()`, `Nothing`, depending on the language and the type function must to return.

Man, I am sorry for this.

I tried to fix it silently. Wrote a bug report & right away called you, drawn your attention to the particular place in code where this happens. Then I saw you do not giving way, so I decided to fix it silently myself. I called it a slip, well, because it is a slip, and did not draw any attention, but you just not wanted to let me. So to have way I needed to prove it to you. Thank you for understanding.

I think, we can say, seems like we tested the PR here.
(and while writing this - I really did a rebuild.)
