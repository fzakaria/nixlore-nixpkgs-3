From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC panic on darwin when building the static library of packages that depend on packages that link with libc++
Date: Fri, 15 Feb 2019 21:59:46 +0000
Message-ID: <55848.c464217801@nixpkgs.nixlore.dev>
In-Reply-To: <55848@nixpkgs.nixlore.dev>
References: <55848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55848#issuecomment-464217801
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this looks wrong:

https://github.com/NixOS/nixpkgs/commit/72e1764199805ab6e602fa3762a4d95bfdf80cb8

We should be building these starically.

/cc @twey

Why is this being done? We should see if reverting fixes this.
