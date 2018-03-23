From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/atd : remove non-deterministic test of batch command
Date: Fri, 23 Mar 2018 00:15:06 +0000
Message-ID: <37507.c375498773@nixpkgs.nixlore.dev>
In-Reply-To: <37507@nixpkgs.nixlore.dev>
References: <37507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37507#issuecomment-375498773
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test also runs "at", waits 1.5 minutes and expects "atd" to have performed the job by then. That's not deterministic either. How about polling every 30s or so, for batch and atd to perform their job, with timeout after 15 minutes? (If that's not enough, I think Hydra is run under way too heavy load.)
