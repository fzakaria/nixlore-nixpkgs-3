From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: init at 3.4.1
Date: Mon, 11 May 2020 18:11:48 +0000
Message-ID: <87258.rc423226220@nixpkgs.nixlore.dev>
In-Reply-To: <87258.rc423195985@nixpkgs.nixlore.dev>
References: <87258@nixpkgs.nixlore.dev> <87258.rc423195985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87258#discussion_r423226220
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

Two major issues with using generator tools are:

- large generated files (maybe ~10mb in case of code-server), which I cannot put into nixpkgs repo as they just unnecessary pollute repo.
- community maintained tool, that tries to wrap other package manager, usually in imperfect way and can present much pain for the one creating or updating the package

I think static output hashes are best tool we have. Personally I would want to throw away purity for some derivations, as I trust underlying package manager, but nix philosophy is well to be pure, but this sometimes present great pain when just trying to package something, already spending maybe days figuring out how to do it "nix way".
