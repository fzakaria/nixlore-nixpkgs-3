From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Tue, 04 Feb 2020 19:00:30 +0000
Message-ID: <78640.c582063315@nixpkgs.nixlore.dev>
In-Reply-To: <78640@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#issuecomment-582063315
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I like the idea of `protectPath`, for both being able to audit modules more easily but also for telling module authors "watch out, you're handling a path to a secret, don't expose it". I'll make sure to incorporate this idea.

Some comments on what you said:
- I don't think it makes sense to support in-memory secrets in any way, because the only way to extract information out of Nix (for a NixOS build) is via derivations, and those are in the Nix store, which is no good for secrets. Maybe in the future when there's something for https://github.com/NixOS/nix/issues/8, but not for now
- Note that these use cases should be supported:
  1. `secretPath = secretInNixStore ./the-secret`: A path literal to a file not in the store is imported into the store (the file has to exist in the eval host) and copied to the target host
  2. `secretPath = secretInNixStore /nix/store/xxx-hello`: A path literal to a file in the store already (could be a symlink pointing to a store file) is not imported into the store since it's already there (but the path has to exist in the eval host), but is copied to the target host
  3. `secretPath = "/run/keys/the-secret"`: A string to a path is just passed along, expected to exist at runtime (not on the evaluation host). This does not need `secretInNixStore`.
  4. `secretPath = secretInNixStore "/nix/store/xxx-hello"`: A string to a path in the Nix store on the target host. Could be useful if the secret is put into the store on the target host through other means.

  So using a literal means "Is going to be in the eval hosts store", while a string means "Is going to be in the target host". But note that 3. is the target use case, as it doesn't mean to have secrets in the store, which is why all the others require `secretInNixStore`.
