From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] framac: 18 -> 19 and update why3
Date: Wed, 19 Jun 2019 23:07:43 +0000
Message-ID: <63494.rc295558837@nixpkgs.nixlore.dev>
In-Reply-To: <63494.rc295435643@nixpkgs.nixlore.dev>
References: <63494@nixpkgs.nixlore.dev> <63494.rc295435643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63494#discussion_r295558837
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/why3/with_provers.nix b/pkgs/applications/science/logic/why3/with_provers.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, makeWrapper, why3 }:
> +solvers:

Ah, I see what you mean. Yeah, in retrospect I think this is probably fine then. I suppose it also avoids any confusing case where you might have `solvers` in scope (e.g. using `newScope`) which would be pretty confusing.
