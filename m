From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Fri, 04 Oct 2019 20:53:19 +0000
Message-ID: <65041.c538556065@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-538556065
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very bizarre -- it seems like this shouldn't be building on my machine at all! both linux and darwin are singleton lists, so the types shouldn't match up.

@vladmaraev, can you try to build with `platforms = with lib.platforms; linux ++ lib.optionals (!cudaSupport) darwin;`? I think it would be better to block darwin-cuda support here instead of in a top-level assert statement. Also, all of these have been working for me, so I think nix is doing something weird with caching and lazy evaluation on my box.
