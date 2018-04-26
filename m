From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add top-level/overrides.nix for package overrides
Date: Thu, 26 Apr 2018 12:47:52 +0000
Message-ID: <39515.c384628688@nixpkgs.nixlore.dev>
In-Reply-To: <39515@nixpkgs.nixlore.dev>
References: <39515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39515#issuecomment-384628688
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really like this `overrides.nix` since that that puts the attributes for `foo` and `foo-light` into different locations

Also for this comment:
````
 +# These are default overrides and should not be used directly in
￼ +# Nixpkgs. They are mainly for convenience for users and backward
￼ +# compatibility. There is no plan to remove these, but the hope is
￼ +# that we will eventually have such great support for "feature flags"
￼ +# that these will no longer be necessary.
````
IMHO there are clear benefits of these `foo-light` packages over `foo.override { enableBar = false; }`,
 namely that using the explicit attributes guarantees that Hydra has built it. Also it should be more future-proof, as in if `foo` gains a new large dependency (say a `enableBaz ? true`) whoever adds `enableBaz` can at the same time add a `enableBaz = false;` to `foo-light, instead of having the user find out later why their package became bloated again.
