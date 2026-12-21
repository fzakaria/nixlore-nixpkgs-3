From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tagstudio: init at 9.6.4
Date: Mon, 21 Dec 2026 01:25:27 +0000
Message-ID: <599571.rc4996094430@nixpkgs.nixlore.dev>
In-Reply-To: <599571.patch.2130cd568afd@nixpkgs.nixlore.dev>
References: <599571@nixpkgs.nixlore.dev> <599571.patch.2130cd568afd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599571#discussion_r4996094430
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221012527.ykHDc1eWwSJml2EyRyEFvXv-ubFwhQYdsg_Y8xMzZr8@z>

> diff --git a/pkgs/by-name/ta/tagstudio/package.nix b/pkgs/by-name/ta/tagstudio/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +    description = "User-focused photo and file management system built around tags";
> +    homepage = "https://docs.tagstud.io/";
> +    downloadPage = "https://github.com/TagStudioDev/TagStudio";
> +    changelog = "https://github.com/TagStudioDev/TagStudio/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ rezadoz ];
> +    mainProgram = "tagstudio";
> +    platforms = lib.platforms.unix;

for now aarch64-darwin fails, so that's all we can guarantee (and btw `lib.platforms.unix` also advertises BSDs and Cygwin)

```suggestion
    platforms = lib.platforms.linux;
```
