From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Mon, 11 May 2020 17:50:56 +0000
Message-ID: <87258.rc423214410@nixpkgs.nixlore.dev>
In-Reply-To: <87258.rc423195985@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev> <87258.rc423195985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#discussion_r423214410
X-GitHub-Login: Ma27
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

The issue is described here: https://github.com/NixOS/nix/issues/2270

Although I know that `yarn2nix` can be painful in some cases, is there any reason not to use it here?
