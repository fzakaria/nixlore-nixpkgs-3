From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit no longer complains when rev/hash don't match
Date: Mon, 15 May 2017 07:13:24 +0000
Message-ID: <25755.c301394682@nixpkgs.nixlore.dev>
In-Reply-To: <25755@nixpkgs.nixlore.dev>
References: <25755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25755#issuecomment-301394682
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the `urlToName` function in `pkgs/build-support/fetchgit/default.nix` shows that it has only ever worked properly for refs that are commit hashes and not e.g. `refs/tags/foo` what's being used here.
