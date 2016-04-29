From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Fri, 29 Apr 2016 14:08:24 +0000
Message-ID: <14907.c215727693@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-215727693
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No matter what this PR is about, but I think it certainly makes more sense to have this check once rather than twice. So if I didn't miss something, using a bash array variable to enumerate over the env variables is still the safest option, because no matter how "garbled" the variable is, it still gets passed correctly to `substitute`, even with spaces.

However, I **did** miss something, which are variables like `_`, which we probably don't want to be substituted. Unfortunately, having a check against `^[a-zA-Z_]+[a-zA-Z0-9_]*$` _will_ substitute the variable (the previous regex in `substituteAll` did only match against `[a-z]`).
