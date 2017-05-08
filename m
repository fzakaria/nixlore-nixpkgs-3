From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activator: remove package from package-set
Date: Mon, 08 May 2017 17:03:58 +0000
Message-ID: <25616.rc115299263@nixpkgs.nixlore.dev>
In-Reply-To: <25616.rc115297811@nixpkgs.nixlore.dev>
References: <25616@nixpkgs.nixlore.dev> <25616.rc115297811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25616#discussion_r115299263
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6320,8 +6320,6 @@ with pkgs;
>  
>    ### DEVELOPMENT / TOOLS
>  
> -  activator = callPackage ../development/tools/activator { };

done. It gives me now the following output when trying to build:

```
→ nix-build -A activator
error: Typesafe Activator was removed in 2017-05-08 as the actual package reaches end of life.

See https://github.com/NixOS/nixpkgs/pull/25616
and http://www.lightbend.com/community/core-tools/activator-and-sbt
for more information.
```

I've squashed it into the previous commit as it directly belongs to this change.
