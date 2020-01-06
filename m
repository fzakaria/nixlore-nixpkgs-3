From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Cleanup buildRustCrate expression
Date: Mon, 06 Jan 2020 23:36:50 +0000
Message-ID: <75563.rc363533275@nixpkgs.nixlore.dev>
In-Reply-To: <75563.rc363462659@nixpkgs.nixlore.dev>
References: <75563@nixpkgs.nixlore.dev> <75563.rc363462659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75563#discussion_r363533275
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/helpers.nix b/pkgs/build-support/rust/build-rust-crate/helpers.nix
> @@ -3,23 +3,23 @@
> [...]
>         let p = toString (src + ("/" + f));
>         in
>         p == path || (lib.strings.hasPrefix (p + "/") path)
>       ) includedFiles
>    ) src;
> -  exclude = excludedFiles: src: builtins.filterSource (path: type:
> -    lib.lists.all (f:
> +  exclude = excludedFiles: src: lib.filterSource (path: type:

oh wow, sorry. I thought I fixed that since I ran into the exact same issue. I'll push a fix later.
