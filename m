From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aflplusplus: 2.59c -> 2.64c
Date: Tue, 28 Apr 2020 19:01:54 +0000
Message-ID: <85950.c620796186@nixpkgs.nixlore.dev>
In-Reply-To: <85950@nixpkgs.nixlore.dev>
References: <85950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85950#issuecomment-620796186
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if you are able to pass these extras through, these will be runtime-resolved dependencies (if you coincidentally end up with the another `clang` in your runtime env it will break), and a well built package shouldn't have to rely on its runtime environment to work properly. 

We also shouldn't unnecessarily spew our dependencies into the package user's runtime env, because it makes using more than one package which has taken this attitude at the same time almost impossible.
