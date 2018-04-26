From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add top-level/overrides.nix for package overrides
Date: Thu, 26 Apr 2018 20:27:07 +0000
Message-ID: <39515.c384778114@nixpkgs.nixlore.dev>
In-Reply-To: <39515@nixpkgs.nixlore.dev>
References: <39515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39515#issuecomment-384778114
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So one idea I've been thinking about is having an option to do a "light" eval where it ignores "aliases.nix" and "overrides.nix". I'm hoping that will speed up evaluations of Nix. Right now it won't work because lots of things refer to both aliases and overrides, but hopefully we can get rid of some of these over time.
