From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Policy for outdated packages
Date: Sat, 21 Apr 2018 02:00:28 +0000
Message-ID: <39282.c383259182@nixpkgs.nixlore.dev>
In-Reply-To: <39282@nixpkgs.nixlore.dev>
References: <39282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39282#issuecomment-383259182
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, I would say the policy should be to always use the latest version (even if things break). Some people disagree, but with release channels every 6 months, hopefully they will get more comfortable with breaking things.

Usually things like this get out of date when we don't have an active maintainer for it. Things like Haskell and Python have extremely active maintainers but Mono does not (but we're always looking for new maintainers).

As a side note, if you do know of any confirmed vulnerabilities in Mono or really anything else, please make a PR adding "meta.knownVulnerabilities" array with an identifier and a description of the vulnerability. I will gladly merge any PR doing this very quickly! We definitely want to be as secure as possible.
