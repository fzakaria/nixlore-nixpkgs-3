From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powershell: fix the build
Date: Wed, 13 Jun 2018 13:17:07 +0000
Message-ID: <41907.rc195076571@nixpkgs.nixlore.dev>
In-Reply-To: <41907.rc194981757@nixpkgs.nixlore.dev>
References: <41907@nixpkgs.nixlore.dev> <41907.rc194981757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41907#discussion_r195076571
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/powershell/default.nix b/pkgs/shells/powershell/default.nix
> @@ -22,7 +23,7 @@ stdenv.mkDerivation rec {
>    };
>  
>    buildInputs = [ autoPatchelfHook makeWrapper ];
> -  propagatedBuildInputs = [ libunwind libuuid icu curl cacert less openssl ];
> +  propagatedBuildInputs = [ cacert less ] ++ libraries;

As for `PAGER`, this is because there's a bug handling PAGER with arguments in the current release and there's a comment in this in the original nix file for PowerShell:

```nix
# TODO: remove PAGER after upgrading to v6.1.0-preview.1 or later as it has been addressed in
# https://github.com/PowerShell/PowerShell/pull/6144
```

Without this setting, current version will fail commands like `Help`:

```
PS /home/yrashk/Projects/nix/nixpkgs> help                                                                                                                                                                          
Get-Command : The term 'less -R' is not recognized as the name of a cmdlet, function, script file, or operable program.
Check the spelling of the name, or if a path was included, verify that the path is correct and try again.
```

Once 6.1 is released, this can be removed.
