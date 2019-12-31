From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 1.7.0 -> 1.9.0
Date: Tue, 31 Dec 2019 17:44:43 +0000
Message-ID: <76730.rc362254804@nixpkgs.nixlore.dev>
In-Reply-To: <76730.patch.7cbf0ef7f0dd@nixpkgs.nixlore.dev>
References: <76730@nixpkgs.nixlore.dev> <76730.patch.7cbf0ef7f0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76730#discussion_r362254804
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texlab/default.nix b/pkgs/development/tools/misc/texlab/default.nix
> @@ -3,32 +3,23 @@
> [...]
> +  version = "1.9.0";
>  
>    src = fetchFromGitHub {
>      owner = "latex-lsp";
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "0b9lw6cmh7gyzj0pb3ghvqc3q7lzl12bfg9pjhl31lib3mmga8yb";
> +    rev = "e38fe4bedc9d8094649a9d2753ca9855e0c18882"; # 1.9.0 + patches for building citeproc-db

```suggestion
    # 1.9.0 + patches for building citeproc-db, see https://github.com/latex-lsp/texlab/pull/137
    rev = "e38fe4bedc9d8094649a9d2753ca9855e0c18882";
```
