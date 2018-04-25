From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: disable `doCheck` and `doInstallCheck` where it fails
Date: Wed, 25 Apr 2018 11:19:35 +0000
Message-ID: <39463.c384252133@nixpkgs.nixlore.dev>
In-Reply-To: <39463@nixpkgs.nixlore.dev>
References: <39463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39463#issuecomment-384252133
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti

> This PR adds `doCheck = false` to GHC version 8.2.2, but not to any of the other versions we have even though they'll surely need the same setting.

Interestingly, no, at least not for the older ones. I compiled a bunch of them and only this one was broken for some reason.

> I suppose this PR cannot be expected to be "complete"

This PR is maybe a third of all the changes. And even then I didn't try to recompile every single thing, so there are going to be errors even after (and if) the whole patchset is merged.

Also I wouldn't recommend switch `doCheck` to true for Hydra by default (unless we make that into an impurity), but ofborg could totally do selective `doCheck` by default.

@7c6f434c

> This PR would be a rebuild anyway: there are some cleanups in the layout of the shell script parts of some expressions.

In the perfect world `mkDerivation` would normalize shell scripts that that would be a noop too :)
