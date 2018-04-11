From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gap: 4r8p3 -> 4r8p10
Date: Wed, 11 Apr 2018 14:55:35 +0000
Message-ID: <38754.c380482307@nixpkgs.nixlore.dev>
In-Reply-To: <38754@nixpkgs.nixlore.dev>
References: <38754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38754#issuecomment-380482307
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently I don't understand why some PRs do not get evaluated. Here it was just WIP, though, and I didn't force an eval afterwards.

Explanation of the problem: it used `platforms`, but `meta` was not `rec` so it took platforms from `with stdenv.lib;` and `meta.hydraPlatforms = stdenv.lib.platforms;` doesn't work well. Now the conditional uses `hydraPlatforms = … meta.platforms;` which should work.
