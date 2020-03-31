From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uberwriter: renamed to apostrophe
Date: Tue, 31 Mar 2020 10:58:38 +0000
Message-ID: <83503.rc400822618@nixpkgs.nixlore.dev>
In-Reply-To: <83503.patch.db9a868fe6bd@nixpkgs.nixlore.dev>
References: <83503@nixpkgs.nixlore.dev> <83503.patch.db9a868fe6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83503#discussion_r400822618
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/apostrophe/default.nix b/pkgs/applications/editors/apostrophe/default.nix
> @@ -10,14 +10,13 @@ let
> [...]
> -    owner  = pname;
> -    repo   = pname;
> -    rev    = "0647b413407eb8789a25c353602c4ac979dc342a";
> -    sha256 = "19z52fpbf0p7dzx7q0r5pk3nn0c8z69g1hv6db0cqp61cqv5z95q";
> +  pname = "apostrophe";
> +  version = "unstable-2020-03-20";
> +
> +  src = fetchgit {

Use `fetchFromGitlab`, it has an parameter for sites != gitlab.com as well.
