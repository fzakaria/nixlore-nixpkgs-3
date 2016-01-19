From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activation-script module: add environment.usrbinenv option
Date: Tue, 19 Jan 2016 17:23:45 +0000
Message-ID: <12481.c172924924@nixpkgs.nixlore.dev>
In-Reply-To: <12481@nixpkgs.nixlore.dev>
References: <12481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12481#issuecomment-172924924
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd probably make it visible (this is probably why @peti couldn't find the other one even though he knew it was there) and give it `types.nullOr types.path`, to allow us to not create the symlink at all. I'd also amend `binsh` to be visible and nullable in the same way, but wouldn't hold up this PR for that if it's controversial since I think this is providing 90% of the value right now.
