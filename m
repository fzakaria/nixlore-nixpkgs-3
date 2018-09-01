From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Deprecate string configureFlags
Date: Sat, 01 Sep 2018 14:46:18 +0000
Message-ID: <45886.c417864406@nixpkgs.nixlore.dev>
In-Reply-To: <45886@nixpkgs.nixlore.dev>
References: <45886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45886#issuecomment-417864406
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't something like this necessary as a first step to get nixpkgs ready for structured builder attributes? 

Well, for one we first need a transition plan for not silently breaking code which has list elements 
with spaces (i.e. things like `[ "--foo 123" "--bar 456" ]`) and assume the current behaviour.
