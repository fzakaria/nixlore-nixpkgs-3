From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildenv: read propagated-user-env-packages line-by-line
Date: Mon, 24 Jul 2017 15:52:00 +0000
Message-ID: <27427.c317467004@nixpkgs.nixlore.dev>
In-Reply-To: <27427@nixpkgs.nixlore.dev>
References: <27427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27427#issuecomment-317467004
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij So I'm now thinking it's import that when reading we support both `' '` and whatever the new deliminator is, not only so new Nix supports old nixpkgs, but so that packages from different nixpkgs can be mixed together. It wouldn't be a breaking change for Nix or Nixpkgs, but just a bump of `lib/minver.nix`. The old deliminator, `' '` would be considered deprecated, however. Down the road, when Nixpkgs has been using the new deliminator for a major release or two, we can *then* stop accepting it on read---a breaking change but one causing little breakage in practice.

Given that plan, however, I find using '\0' somewhat unpalatable because that would mean using `'\0'` and `' '` as deliminator which strikes me as very odd / giving a false sense of security. But, I could be convinced as the plan is to deprecate `' '` eventually anyways.
