From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gflags: fix build on case-insensitive filesystems
Date: Sat, 31 Mar 2018 09:52:29 +0000
Message-ID: <38157.rc178428233@nixpkgs.nixlore.dev>
In-Reply-To: <38157.patch.66bbee3b8127@nixpkgs.nixlore.dev>
References: <38157@nixpkgs.nixlore.dev> <38157.patch.66bbee3b8127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38157#discussion_r178428233
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gflags/default.nix b/pkgs/development/libraries/gflags/default.nix
> @@ -7,4 +7,9 @@ stdenv.mkDerivation
> [...]
>        };
>      nativeBuildInputs = [ cmake ];
> +    # The unpacked source contains a file called 'BUILD', and cmake creates
> +    # a directory called 'build'. To fix building on the case-insensitive
> +    # filesystems commonly seen on darwin machines, rename 'BUILD' so it won't
> +    # conflict with the directory (it's for the unrelated build tool "bazel").
> +    prePatch = "mv BUILD BUILD.bazel";
>    }

Could you also add meta.platforms, otherwise this won't get built by hydra.
