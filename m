From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to cross compile pkgs.gcc
Date: Thu, 10 May 2018 03:45:23 +0000
Message-ID: <25212.c387943461@nixpkgs.nixlore.dev>
In-Reply-To: <25212@nixpkgs.nixlore.dev>
References: <25212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25212#issuecomment-387943461
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TravisWhitaker I'd have said, make sure coreutils (like every tool in cc-wrapper) comes from `buildPackages`. But it looks like it does? this seems to be the coreutils in stdenv causing problems, which is very odd, all the tools in stdenv should come from `buildPackages` too.
