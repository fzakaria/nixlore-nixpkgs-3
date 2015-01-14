From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix fetchFromGithub to work with revs that contain '/'
Date: Wed, 14 Jan 2015 16:26:47 +0000
Message-ID: <5769.c69943655@nixpkgs.nixlore.dev>
In-Reply-To: <5769@nixpkgs.nixlore.dev>
References: <5769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5769#issuecomment-69943655
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably we should just make `name` overridable, e.g.

```
fetchFromGitHub = { owner, repo, rev, sha256, name ? "${repo}-${rev}-src"  }: fetchzip {
  inherit name;
 ...
```

That's similar to `fetchurl` which also sometimes needs an overriden `name`.
