From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Mon, 20 Apr 2020 08:59:54 +0000
Message-ID: <76653.rc411211551@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc410888784@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc410888784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r411211551
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -0,0 +1,80 @@
> [...]
> +  homeLibraries = "path/to/my/package.agda-lib";
> +}
> +```
> +
> +Agda will not by default use these libraries. To tell agda to use the library we have some options:
> +- Call `agda` with the library flag:
> +```
> +$ agda -l standard-library -i . MyFile.agda

> Only thing I can think of which might be happening here is that it tries to use your my-lib library, but it isn't compiled and so it tries to compile it but it can't because you've put it in the nix store

Oh yes that's probably what the second error means. I'll try and change the example.
