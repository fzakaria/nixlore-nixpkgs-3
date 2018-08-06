From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] check-meta.nix: implement `config.permittedUnfreePackages`
Date: Mon, 06 Aug 2018 19:15:44 +0000
Message-ID: <44518.c410821820@nixpkgs.nixlore.dev>
In-Reply-To: <44518@nixpkgs.nixlore.dev>
References: <44518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44518#issuecomment-410821820
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO `check-meta.nix` is already over-engineered enough, so let's not make it even more complicated.

The actual change of this PR is just

```diff
-  allowUnfreePredicate = config.allowUnfreePredicate or (x: false);
+  allowUnfreeDefaultPredicate = x: builtins.elem x.name (config.permittedUnfreePackages or []);
+  allowUnfreePredicate = x: (config.allowUnfreePredicate or allowUnfreeDefaultPredicate) x;
```

which simply duplicates the "Unfree" case up to the renaming of the variables (which, arguably, actually makes things simpler, as in "more consistent"), the rest is to make check-meta errors less copy-pastey and prettier.

I split the patch into two to make this clearer.

> Also, `permitted` -> `allowed` for consistency.

The similar option for `Unfree` is named `config.permittedUnfreePackages` and `config.permittedInsecurePackages` for `Insecure`. I'm ok with using either scheme, but renaming those options would be quite a pain, so the current name is consistent enough, I think.
