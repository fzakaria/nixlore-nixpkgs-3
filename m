From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Fri, 17 Apr 2020 06:31:58 +0000
Message-ID: <85103.c615069285@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#issuecomment-615069285
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Search for `requiredPythonModules`, it exists for identifying packages that belong together. I think something similar was done (or is still a PR) for Perl.

Thinking about it further, I suppose we may want something like
```
passthru = {
    wrappers = {};
    tags = {};
};
```

The env builder takes a set of packages to include, and a set of functions that use the tags to construct wrappers, somewhat like your encyclopedia. A tag can be a derivation but also a string. As long as its an identifier. How the wrapper is constructed is up to the rules passed to the env builder. Environment variables could be used as tag names.

`tags` is then for saying "this is this type of thing" and `wrappers` for forcing some explicit value. 

Note also that the rules can be different depending on whether they are for `buildEnv` or for wrapping executables in a "normal" derivation.
