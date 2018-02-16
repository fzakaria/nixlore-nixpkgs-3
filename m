From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] caffe2: init at 0.8.1
Date: Fri, 16 Feb 2018 05:49:08 +0000
Message-ID: <34956.rc168679886@nixpkgs.nixlore.dev>
In-Reply-To: <34956.rc168603633@nixpkgs.nixlore.dev>
References: <34956@nixpkgs.nixlore.dev> <34956.rc168603633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34956#discussion_r168679886
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/caffe2/update_clang_cvtsh_bugfix.patch b/pkgs/development/libraries/science/math/caffe2/update_clang_cvtsh_bugfix.patch
> @@ -0,0 +1,55 @@
> +diff --git a/caffe2/perfkernels/cvtsh_ss_bugfix.h b/caffe2/perfkernels/cvtsh_ss_bugfix.h

Thanks for the suggestion. As a single patch, I suspect not.

557f877 in https://github.com/caffe2/caffe2/commits/master/caffe2/perfkernels/cvtsh_ss_bugfix.h is in v0.8.1 and there're 4-5 patches upstream to cover various versions/flavors of clang.

But then, what the patch does is to replace `cvtsh_ss_bugfix.h` at v0.8.1 by that of the current master, so I could fetch a newer `cvtsh_ss_bugfix.h` and override by it in one of the build hooks.
