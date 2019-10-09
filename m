From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 19.09: Fixup kea for unique 19.09 mariadb changes
Date: Wed, 09 Oct 2019 06:58:06 +0000
Message-ID: <70832.c539865850@nixpkgs.nixlore.dev>
In-Reply-To: <70832@nixpkgs.nixlore.dev>
References: <70832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70832#issuecomment-539865850
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb master has a completely different setup for mysql, where libmysqlclient is now used instead; so there was already divergence. It's quite unfortunate that (1) this change was made without checking reverse dependencies (i.e. staging-19.09 was merged without regards to what it broke) and that (2) this happened so late in the run-up to the release… But hey, I guess the best we can do at this point is fix it and move on :) Thanks for the fix, which I seem to have missed in 724dbda1e0ca746546c61c5560833d0f265b931a!
