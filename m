From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rewrite `fetchgitLocal`
Date: Thu, 08 Oct 2015 16:44:49 +0000
Message-ID: <10176.c146617082@nixpkgs.nixlore.dev>
In-Reply-To: <10176@nixpkgs.nixlore.dev>
References: <10176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10176#issuecomment-146617082
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 that's exactly why I wrote `fetchgitLocal` in the first place. Using `src = ./.` causes needless recompilation due to build artifacts, and can also be **extremely** slow since it has to hash all of the build artifacts.
