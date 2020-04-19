From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Sun, 19 Apr 2020 18:03:43 +0000
Message-ID: <76653.rc410958488@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc410888784@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc410888784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r410958488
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

I tried to add a test, but it OOMs on my machine: https://github.com/turion/nixpkgs/tree/agda-rework
