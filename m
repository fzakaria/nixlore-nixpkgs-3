From: "urbas" <urbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: add support for armv7l targets
Date: Sun, 10 Nov 2019 11:57:32 +0000
Message-ID: <72480.rc344487709@nixpkgs.nixlore.dev>
In-Reply-To: <72480.rc344417274@nixpkgs.nixlore.dev>
References: <72480@nixpkgs.nixlore.dev> <72480.rc344417274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72480#discussion_r344487709
X-GitHub-Login: urbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/e2fsprogs/default.nix b/pkgs/tools/filesystems/e2fsprogs/default.nix
> @@ -1,5 +1,21 @@
> [...]
> +    "m_mmp_bad_csum"
> +    "m_mmp_bad_magic"
> +    "t_mmp_1on"
> +    "t_mmp_2off"
> +  ] ++
> +    # Remove a test that fails on 32bit ARMv7 architectures
> +    # https://github.com/NixOS/nixpkgs/issues/72473
> +    (lib.optional (stdenv.hostPlatform.parsed.cpu.name == "armv7l") "m_hugefile");

Tbh, it feels wrong to disable tests just because of Raspbian. If it works on NixOS, I'd rather keep the test enabled. Besides, this commit doesn't technically fit the title of the pull request. I'll remove this commit.
