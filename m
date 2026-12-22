From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix vulkan build with prefetch shaderc deps
Date: Tue, 22 Dec 2026 18:22:20 +0000
Message-ID: <605331.rc5021925358@nixpkgs.nixlore.dev>
In-Reply-To: <605331.rc5001288035@nixpkgs.nixlore.dev>
References: <605331@nixpkgs.nixlore.dev> <605331.rc5001288035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605331#discussion_r5021925358
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222182220.SrK5RGinXKX93lqDFu6wwqGc08RxIdcH39Ni6UyhTQk@z>

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -60,6 +60,40 @@ let
>    buildNumber = "13368";
>    buildCommit = "7b923e6";
>  
> +  # Refs pinned in upstream ggml/src/ggml-vulkan/cmake/shaderc/sources.json

I agree with @kurnevsky here.

---

I don't think our goals 100% align with upstream. In nixpkgs, we lean to devendor if possible. Of course, if we know that upstream is extremely sensitive to these dependencies and break, we should consider using their exact pins; but AFAIU this is not the case here.

We have history of patching some of these components for nixpkgs to fix build and runtime issues. There's also history of CVEs in some of these components (though, as I understand, these CVEs mostly affected compile time only).

Maybe @Ralith (glslang and spirv-tools maintainer) could give their input on how we should approach it.
