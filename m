From: "dehnert" <dehnert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utils.genJqSecretsReplacement: Allow naming credentials to facilitate fetching credentials from a secret managers over sockets
Date: Tue, 22 Dec 2026 06:47:53 +0000
Message-ID: <604352.c7940244358@nixpkgs.nixlore.dev>
In-Reply-To: <604352@nixpkgs.nixlore.dev>
References: <604352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604352#issuecomment-7940244358
X-GitHub-Login: dehnert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222064753.TopNmWRcgv2yfmrmMArb9PGr0Y1znRZr-0L9On9goXQ@z>

Looks like some people who have added genJqSecretsReplacement features in the past and might be interested in this PR include @talyz @linyinfeng @oddlama

One thing that I'm noticing is that `genJqSecretsReplacement` is growing somewhat complicated -- that doc comment is 100+ lines / 500+ words, and it's got a couple pieces of functionality now beyond just "set `_secret` to load from a file" -- `quote` and (with this PR) `credential`. Individual settings [say things like](https://search.nixos.org/options?query=services.immich.settings&type=options#show=option%253Aservices.immich.settings) "You can load secret values from a file in this configuration by setting `somevalue._secret = "/path/to/file"` instead of setting `somevalue` directly."

Is there a good way to document `genJqSecretsReplacement` directly in the manual so that settings that use it can link to it for more on what's possible? (The doc comment is useful, but AFAIK not easily linkable.) I briefly skimmed the [manual](https://nixos.org/manual/nixos/stable/) and didn't see a good home -- I'm happy to write some docs (maybe in a new PR) if anybody can suggest where to put them. (I guess the wiki is an option though I'm not sure the module docs tend to link there.)
