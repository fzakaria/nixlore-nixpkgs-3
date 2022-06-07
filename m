From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _module.args.name gets merged on assignment
Date: Tue, 07 Jun 2022 10:13:36 +0000
Message-ID: <53458.c1148472034@nixpkgs.nixlore.dev>
In-Reply-To: <53458@nixpkgs.nixlore.dev>
References: <53458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53458#issuecomment-1148472034
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason we have been using config._module.args.utils is because https://github.com/zhaofengli/colmena/issues/94 has been preventing us from using readOnly functions straight in explicit options.

> We'll want to set its freeformType to `lazyAttrsOf raw` though, as `_module.args` has always been open for extension like that. The point of freeformType is that it doesn't prevent the improvement of types. Since #156533, you don't even have to specify that you're type-merging with the `_module.args` submodule anymore, so you'd be able to say directly: `_module.args.foo = mkOption { }`.

Okay, wouldn't that work then? As long as #156533 exists, we can inject new options (and pick something other than `raw` with mergeable types).
