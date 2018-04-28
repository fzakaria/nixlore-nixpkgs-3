From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] .version: don't read from `.version` and deduplicate `.version-suffix` references
Date: Sat, 28 Apr 2018 12:11:24 +0000
Message-ID: <39416.c385170410@nixpkgs.nixlore.dev>
In-Reply-To: <39416@nixpkgs.nixlore.dev>
References: <39416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39416#issuecomment-385170410
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dezgeg I guess you're right, we shouldn't break this espcially when it's in `lib` and `nix` references to this attribute.
I'll adjust my last commit to retain `lib.nixpkgsVersion` as alias with deprecation warning and write about it in the release notes :-)
