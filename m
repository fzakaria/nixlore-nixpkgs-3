From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/system-path: remove wrappers from system-path
Date: Fri, 30 Aug 2019 23:50:53 +0000
Message-ID: <67795.rc319700958@nixpkgs.nixlore.dev>
In-Reply-To: <67795.rc319694152@nixpkgs.nixlore.dev>
References: <67795@nixpkgs.nixlore.dev> <67795.rc319694152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67795#discussion_r319700958
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/system-path.nix b/nixos/modules/config/system-path.nix
> @@ -135,6 +135,8 @@ in
>        # outputs TODO: note that the tools will often not be linked by default
>        postBuild =
>          ''
> +          find $out/bin -maxdepth 1 -name ".*" -type l -delete

Yeah good call. ```.*-wrapped``` works
