From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python: add pythonRemoveTestsDirHook
Date: Tue, 03 Mar 2020 10:22:28 +0000
Message-ID: <81538.c593875227@nixpkgs.nixlore.dev>
In-Reply-To: <81538@nixpkgs.nixlore.dev>
References: <81538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81538#issuecomment-593875227
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope we could fix it at the source side instead of fixing up but I think we may have to do it this anyway.

Something I quickly gave a try. So far the issue have been the packages for which an sdist was built using poetry. Rebuilding an sdist for those requires poetry resulting in recursion. The main issue is with those packages built using poetry so I prefer to look at that deeper before using the hammer.
https://github.com/NixOS/nixpkgs/compare/master...FRidh:sdist?expand=1
