From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] git: 2.17.1 -> 2.18.0
Date: Mon, 25 Jun 2018 15:18:50 +0000
Message-ID: <42376.c399989290@nixpkgs.nixlore.dev>
In-Reply-To: <42376@nixpkgs.nixlore.dev>
References: <42376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42376#issuecomment-399989290
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so the issue comes from upstream (https://github.com/git/git/commit/0b5e2ea7cf3b0fd0f4339b7c8b69cb8c5853c0cd) that changed the output format of `git submodule status` to avoid printing `((null))` when the name is not known.

I modified the regex to make this third part optional: https://github.com/dtzWill/nixpkgs/pull/1

@dtzWill Just merge the PR, and test/resubmit ;-)
