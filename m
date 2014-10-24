From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Add buildExternalNixExpression
Date: Fri, 24 Oct 2014 20:43:16 +0000
Message-ID: <4657.c60446399@nixpkgs.nixlore.dev>
In-Reply-To: <4657@nixpkgs.nixlore.dev>
References: <4657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4657#issuecomment-60446399
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requires an import from a derivation, which means:

a) readonly queries will fail
b) you have to build all packages needed to run e.g. fetchurl to instantiate the derivation.
