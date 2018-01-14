From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC][Fun] Prototype Nix 1.12 fetchFromGitHubWithUpdater
Date: Sun, 14 Jan 2018 12:34:48 +0000
Message-ID: <33848.c357508832@nixpkgs.nixlore.dev>
In-Reply-To: <33848@nixpkgs.nixlore.dev>
References: <33848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33848#issuecomment-357508832
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been experimenting with auto-updaters every now and then (https://github.com/dezgeg/nixpkgs/blob/a44210758527fe1f8bdad13b58b3ada209470298/pkgs/common-updater/scripts/list-upstream-versions for my attempts). 

In retrospect, writing all of this in shell was a horrible idea. But my overall idea is that the updaters should have 'phases' just like the Nixpkgs stdenv has, with sensible defaults/heuristics for the phases (just like stdenvs by default assumes the package is built in a autoconf-compatible way).

I've thought of (at least) the following separate phases:
- list all possible upstream versions
- pick the preferred latest version from a list of versions
    - e.g. various packages have the convention that even version numbers are stable ones and odd versions are unstable ones
- actually update the files in the repo
    - this one is separate so that a dry-run-like feature is easy to have
