From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gh-pr-todo: init at 0.4.0
Date: Sun, 29 Mar 2026 06:43:27 +0000
Message-ID: <504436.rc3005799218@nixpkgs.nixlore.dev>
In-Reply-To: <504436.patch.b30065a1b8a3@nixpkgs.nixlore.dev>
References: <504436@nixpkgs.nixlore.dev> <504436.patch.b30065a1b8a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504436#discussion_r3005799218
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260329064327.itLIKBypX6wL_uJh_8jFI5z18x-B497_z-bIiCR9hIU@z>

> diff --git a/pkgs/by-name/gh/gh-pr-todo/package.nix b/pkgs/by-name/gh/gh-pr-todo/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "gh-pr-todo";
> +  version = "0.4.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Suree33";
> +    repo = "gh-pr-todo";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
