From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Tue, 12 May 2020 04:13:19 +0000
Message-ID: <87258.rc423451104@nixpkgs.nixlore.dev>
In-Reply-To: <87258.rc423195985@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev> <87258.rc423195985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#discussion_r423451104
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +    '';
> +    outputHashMode = "recursive";
> +    outputHashAlgo = "sha256";
> +
> +    # to get hash values use nix-build -A code-server.yarnPrefetchCache --argstr system <system>
> +    outputHash = {
> +      x86_64-linux = "197v9660yqhvazalyhc87ciy6q2ii8xxi5bc5y96bck2w0d2y8if";
> +      aarch64-linux = "LiIvGuBismWSL2yV2DuKUWDjIzuIQU/VVxtiD4xJ+6Q=";

Ok, I understand, I just don't want to make packaging too hard and confusing due to multiple layers of abstractions, for a goal that's not even that important in some cases. I had quite some fight with lang2nix tools (implementing pypi2nix long time ago and some node2nix stuff) and when I look back, it was really not worth it for 99% cases.

Regarding this package if there would be a way to store large generated files in some other storage, I could use yarn2nix, but well at the end is the same, just one is more simple. One large file with a lot of hashes or one hash that represents them all.
