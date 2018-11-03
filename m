From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: add support function and use it in a few packages
Date: Sat, 03 Nov 2018 21:27:15 +0000
Message-ID: <49684.rc230568354@nixpkgs.nixlore.dev>
In-Reply-To: <49684.patch.742bce779350@nixpkgs.nixlore.dev>
References: <49684@nixpkgs.nixlore.dev> <49684.patch.742bce779350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49684#discussion_r230568354
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/ocaml/dune.nix b/pkgs/build-support/ocaml/dune.nix
> @@ -0,0 +1,51 @@
> [...]
> +let
> + github-repo-url =
> +  "https://github.com/${src.github-owner}/${if src ? repo then src.repo else pname}";
> +
> + rev = if src ? rev then src.rev else version;
> +in
> +{
> +  src = fetchurl {

I don't think we should add this abstraction it just makes fetching project from different locations harder and one need to learn about this API. For example it makes it harder to use a fork instead.
