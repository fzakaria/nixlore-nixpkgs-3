From: "pstch" <pstch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/transmission: make user configurable
Date: Sat, 24 Aug 2019 17:13:40 +0000
Message-ID: <67393.c524566703@nixpkgs.nixlore.dev>
In-Reply-To: <67393@nixpkgs.nixlore.dev>
References: <67393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67393#issuecomment-524566703
X-GitHub-Login: pstch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Reviewed points

- [X] changes are backward compatible
  _(the default value is the old static value, so there is no change at all by default)
- [X] removed options are declared with `mkRemovedOptionModule`
  _(no removed change)_
- [X] changes that are not backward compatible are documented in release notes
  _(no such change)_
- [X] module tests succeed on darwin/linux
- [X] options types are appropriate
- [X] options description is set
- [X] options example is provided
  _(not provided, but `.user` options seem to not have examples in general)_
- [X] documentation affected by the changes is updated
 _(no documentation for this package in manual)_

##### Possible improvements

- Include package name in the added options, as existing descriptions for `.user` (and `.group`) options mention the name of the service. Suggestion: "User account under which Transmission runs.", as this pattern seems to be used a lot.

##### Comments

- I have just started trying to help review nixpkgs PRs, so this review should be taken with a grain of salt, as I may have misunderstood and missed things (I hope not).
