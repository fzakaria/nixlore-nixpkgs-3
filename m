From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Tue, 28 Jan 2020 10:21:12 +0000
Message-ID: <78640.c579176312@nixpkgs.nixlore.dev>
In-Reply-To: <78640@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#issuecomment-579176312
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I think the main concern is what could happen to the path before and after the `check`.

### Idea: a distinct type

It seems possible to have a bit more control by introducing an actual new type.

This is actually a pattern that works for in-memory secrets too. (`readFile keyPath` etc.)
Having roughly the same interface for actual secrets and paths to secrets is probably a good thing. Although it may seem overengineered for paths, it has some practical benefits.

    # todo: add non-store path validation code to p
    protectPath = p: {
      _type = "secretPath";
      # to protect against generic attrset traversing code
      spillSecret = x: p;
      outPath = throw "Attempt to use a protected path. Protected paths must be explicitly unprotected to make security critical code easier to identify. See <link to manual section about protected paths>";
    };
    unprotectPath = pp: pp.spillSecret null;

That manual section will have guidelines, particularly
 - marking with `protectPath` as soon as possible
 - calling `unprotectPath` as late as possible

On the **module** side, `unprotectPath` will draw attention to code like this, which, particularly if spread out, is rather inconspicuous.

    let keyPath = /. + unprotectPath cfg.keyPath;
         configText = "key = ${keyPath}";
    in { ... config.environment.etc.... = configText ... }

On the **user configuration** side, we can require via `types.secretPath` that the user creates an actual `secretPath` and provide a useful error message with guidelines. Nix linters can require that all usages of `protectPath` are direct applications with literals. Additionally we can have a safe `protectedSubpath` function that operates directly on a `secretPath`, preventing a common mistake being `"${keyDir}/file.key"`
