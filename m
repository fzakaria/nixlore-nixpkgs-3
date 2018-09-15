From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: download using token, not password
Date: Sat, 15 Sep 2018 00:00:01 +0000
Message-ID: <46586.c421513389@nixpkgs.nixlore.dev>
In-Reply-To: <46586@nixpkgs.nixlore.dev>
References: <46586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46586#issuecomment-421513389
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can do without the customized `fetchurl` now, but I would like to find a way to inject the error message. The only method I can think of is to nest overrideDerivation alongside override to add a `postBuild` hook, but that gets pretty messy.
