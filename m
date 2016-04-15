From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vis: init vis at 0.2x (nightly)
Date: Fri, 15 Apr 2016 21:42:45 +0000
Message-ID: <14737.c210658602@nixpkgs.nixlore.dev>
In-Reply-To: <14737@nixpkgs.nixlore.dev>
References: <14737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14737#issuecomment-210658602
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chexxor, There is no contradiction in what I'm saying, but there's a conflation of the `name` attribute and the package name, which are not the same thing. The `name` attribute comprises the package name ("vis-git") and a version string ("1970-01-01").

The `version` attribute currently holds no special meaning. Versions are always parsed out of `name`, using `builtins.parseDrvName`. The algorithm only recognizes version strings that begin with a digit.

If you're interested in this topic, see https://github.com/NixOS/nixpkgs/issues/14572 for discussion about revising the guidelines.
