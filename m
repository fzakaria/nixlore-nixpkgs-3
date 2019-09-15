From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] racerd: fix broken build on Darwin
Date: Sun, 15 Sep 2019 23:00:31 +0000
Message-ID: <68861.rc324485309@nixpkgs.nixlore.dev>
In-Reply-To: <68861.patch.8695a6d8d4dd@nixpkgs.nixlore.dev>
References: <68861@nixpkgs.nixlore.dev> <68861.patch.8695a6d8d4dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68861#discussion_r324485309
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/racerd/default.nix b/pkgs/development/tools/rust/racerd/default.nix
> @@ -2,6 +2,8 @@
> 
>  with rustPlatform;
> 
> +with import <nixpkgs> {};

importing  `<nixpkgs>` is not allowed in nix expressions, you need to pass `Security` as an argument. e.g. https://github.com/NixOS/nixpkgs/commit/8166fc21b87
