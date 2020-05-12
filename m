From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Tue, 12 May 2020 04:18:30 +0000
Message-ID: <87258.rc423452300@nixpkgs.nixlore.dev>
In-Reply-To: <87258.rc423195985@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev> <87258.rc423195985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#discussion_r423452300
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

What am I really missing is better tooling for static output derivations, as for example this is what I find ugly: https://github.com/NixOS/nixpkgs/pull/87258/files#diff-97ddd5942a260ac035c022c0c57de234R122
