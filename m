From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add section on fetching sources
Date: Wed, 29 Apr 2015 20:51:37 +0000
Message-ID: <7635.c97582116@nixpkgs.nixlore.dev>
In-Reply-To: <7635@nixpkgs.nixlore.dev>
References: <7635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7635#issuecomment-97582116
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor the rationale for their existence is that they do provide a generalizable interface for a service, given the intention of fetching a specific revision of a package. If we would encode this external interface directly into each package and it would change that would be more work than just correcting the helper.

@devhell the intention was actually not to demonstrate the usage of fetchgit or fetchFromGitHub, they just happened to be convenient to use for the example, we don't have any helpers for monotone servers which exposes revisions over ftp in nixpkgs. Anyway I agree that the fetchers should be documented but let's start with this.
