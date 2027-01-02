From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: inherit lib functions into global scope
Date: Sat, 02 Jan 2027 03:07:08 +0000
Message-ID: <519141.rc5120344053@nixpkgs.nixlore.dev>
In-Reply-To: <519141.rc5120255239@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev> <519141.rc5120255239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141#discussion_r5120344053
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-vars/replace-vars-with.nix b/pkgs/build-support/replace-vars/replace-vars-with.nix
> @@ -57,24 +77,17 @@
> [...]
>  
>  let
> -  # We use `--replace-fail` instead of `--subst-var-by` so that if the thing isn't there, we fail.
> -  subst-var-by = name: value: [
> -    "--replace-fail"
> -    (lib.escapeShellArg "@${name}@")
> -    (lib.escapeShellArg (lib.defaultTo "@${name}@" value))
> -  ];

Defining it only once in the higher scope saves on memory, since we don't need to allocate a new binding on every call to the function.
