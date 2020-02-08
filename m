From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Sat, 08 Feb 2020 15:00:03 +0000
Message-ID: <78482.c583743945@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-583743945
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was from a Darwin build.

On 2/8/20, Holger Wünsche <notifications@github.com> wrote:
> I don't get the substitution error on my build, even though
> enableSharedLibraries is true by default and an -lib output is created (so I
> am certain I build with this option set to true). For Darwin build the
> replace should be a different one:
> ```
> --replace "\''${_IMPORT_PREFIX}/lib/libLLVM.dylib" "$lib/lib/libLLVM.dylib"
> ```
> was your lastlog-output from a no-Darwin build?
>
> The `rmdir` messages are because we only move some files from the lib
> folder. The same is true for the other llvm-packages (starting with the now
> removed 3.9 in commit d2965a7d85f7ce3f5ce265ca8dc3b73feaae226f ), so I think
> this is not a problem.
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-583731037
