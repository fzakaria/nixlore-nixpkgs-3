From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/meilisearch: init
Date: Mon, 06 Sep 2021 07:25:06 +0000
Message-ID: <84578.c913410426@nixpkgs.nixlore.dev>
In-Reply-To: <84578@nixpkgs.nixlore.dev>
References: <84578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84578#issuecomment-913410426
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I'm taking this over. This is 90% complete though. I was thinking rather than just copying and pasting, that we could merge this and I could add the finishing touches on top. (this would keep attribution).

Just to detail what I think is still missing in this PR
- it needs an assertion that when release mode is production, you need to have a master key
- masterKey is indeed a secret. I'm pondering the best way to handle this. I've open an issue upstream for them to allow secrets to be read from files https://github.com/meilisearch/MeiliSearch/issues/1668
- I'm not sure we need `environment.systemPackages` to include meilisearch
- There are probably 2-3 environment variables missing https://docs.meilisearch.com/reference/features/configuration.html#dumps-destination

Responding to a few comments
- I think it makes sense to keep the package option here, since the package can be compiled with a different feature set
