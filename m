From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utils.genJqSecretsReplacement: Allow naming credentials to facilitate fetching credentials from a secret managers over sockets
Date: Tue, 22 Dec 2026 10:51:27 +0000
Message-ID: <604352.c7947877877@nixpkgs.nixlore.dev>
In-Reply-To: <604352@nixpkgs.nixlore.dev>
References: <604352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604352#issuecomment-7947877877
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the idea :) I found a few things you might wanna look at though

- If two secrets use the same name of the credential with different paths (e.g. if the user mistyped or misconfigured), then systemd just keeps the last one but the the unit still starts, so both get the same secret but that should probably be an eval error
- the name is currently not validated, so if there are some special characters in there like `vault:db` or especially stuff with percent signs will fail when the service starts in weird ways. I think we should put a strict regex on that or something similar to the generated names. also the comment above still says that the names are sanitized and prefixed with an index which is not true here
- eval error when `credential = null`, probably add quote = true in that case (not sure)

Regarding the docs I guess an section in `nixos/doc/manual/configuration/` would work so the options can link to it. But I am not an expert in nixpkgs docs either. A new PR for that would be nice certainly!

Otherwise looks like a good addition to me, thank you!
