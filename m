From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system-path: remove wrappers from system-path
Date: Fri, 30 Aug 2019 22:51:46 +0000
Message-ID: <67795.rc319694152@nixpkgs.nixlore.dev>
In-Reply-To: <67795.patch.54d039f8f45c@nixpkgs.nixlore.dev>
References: <67795@nixpkgs.nixlore.dev> <67795.patch.54d039f8f45c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67795#discussion_r319694152
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -135,6 +135,8 @@ in
>        # outputs TODO: note that the tools will often not be linked by default
>        postBuild =
>          ''
> +          find $out/bin -maxdepth 1 -name ".*" -type l -delete

We need a comment for what this does, and could the match to the wrapped files not be on `.*`.
I'm doubtful that hidden files should be in the system path, but this doesn't actually just grab wrapper files.
