From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: fix vulkan build with prefetch shaderc deps
Date: Tue, 22 Dec 2026 02:08:46 +0000
Message-ID: <605331.c7933960598@nixpkgs.nixlore.dev>
In-Reply-To: <605331@nixpkgs.nixlore.dev>
References: <605331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605331#issuecomment-7933960598
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222020846.YkPcKwbrSaiPi1oxl4eJrjOCHr53Wkc-TLlJVozZGy8@z>

Currently, there don't seem to be any major functional differences in nixpkgs rev. However, the CMake flag `SHADERC_ENABLE_HLSL` does not exist in Shaderc v2026.1 (added in v2026.2), set at https://github.com/ggml-org/llama.cpp/blob/7b923e60af99239b876f33c192b736623ab573cf/ggml/src/ggml-vulkan/cmake/shaderc/CMakeLists.txt#L60.

Furthermore, the upstream seems to assume dependencies newer than the versions pinned in sources.json, at least. In particular, glslang version must match (https://github.com/ggml-org/llama.cpp/blob/7b923e60af99239b876f33c192b736623ab573cf/ggml/src/ggml-vulkan/cmake/shaderc/CMakeLists.txt#L65-L70). Currently, nixpkgs' glslang 16.6.0 happens to match the pinned version.

If we used nixpkgs versions, the build would break the next time upstream bumps their pins in sources.json, since nixpkgs versions wouldn't match.

And most importantly, the nix package provided upstream uses the same approach as this PR (https://github.com/ggml-org/llama.cpp/blob/3f463db4e79139350ce5ab235de63bcc4bb5efdd/.devops/nix/package.nix#L124-L135). While using fetchurl instead of fetchFromGitHub to match the upstream approach is an option, I'll keep it as is for now.
