From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: inherit lib functions into global scope
Date: Sat, 02 Jan 2027 02:44:31 +0000
Message-ID: <519141.rc5120255239@nixpkgs.nixlore.dev>
In-Reply-To: <519141.patch.06984733172a@nixpkgs.nixlore.dev>
References: <519141@nixpkgs.nixlore.dev> <519141.patch.06984733172a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519141#discussion_r5120255239
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102024431.UcsbKTWie-T0PRw5Ul5OtLJY5C9JlS7Iv4wrAo2yK6c@z>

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

Why move this binding?
