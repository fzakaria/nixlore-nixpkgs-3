From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apitrace: 7.1 -> git
Date: Thu, 20 Apr 2017 10:45:02 +0000
Message-ID: <24829.c295678132@nixpkgs.nixlore.dev>
In-Reply-To: <24829@nixpkgs.nixlore.dev>
References: <24829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24829#issuecomment-295678132
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is there a need to use a different versioning scheme here? According to our guidelines the name part should be `apitrace-unstable` and the version part a date `2017-04-11`. 

This will break upgrading with `nix-env` from current versions to this version. That is, in my opinion, correct, because this is not a stable release. Therefore, in my opinion the correct solution here is to add an expression (or override) for this unstable version, next to the current stable version.
