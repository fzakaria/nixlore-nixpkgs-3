From: "Cosipa" <Cosipa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fido2-manage: 0-unstable-2025-06-06 -> 0.2.3
Date: Mon, 28 Dec 2026 23:47:43 +0000
Message-ID: <598263.c8168203724@nixpkgs.nixlore.dev>
In-Reply-To: <598263@nixpkgs.nixlore.dev>
References: <598263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598263#issuecomment-8168203724
X-GitHub-Login: Cosipa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228234743.yJ6wKCtzh5FQxSS1kTC47S7kqcWVmAixrnNd3LUVi2Q@z>

Hi @paepckehh, thanks for working on this!

As @magicquark already pointed out, I also have an open PR targeting the same release: #585745.

I've read both our implementations, and here are a few things I am doing differently:
- In addition to token2-piv-tool, I also expose the three companion CLI utilities (token2-fido2-token, token2-fido2-cred and token2-fido2-assert).
- I apply both upstream token2 libfido2 patches, including upstream's JSON output support for `token2-fido2-token`, which only makes sense if we include that cli in the final package.
- I use cargoHash with the existing upstream Cargo.lock, avoiding the need to maintain a separate copy in nixpkgs, not sure what is the better approach tho.
- I don't exclude the non-hardware PIV test suite `test_parse_key`. I submitted an upstream fix (https://github.com/token2/fido2-manage/pull/70) for the test_parse_key issue, which was merged and included in 0.2.3.
- The existing unstable package explicitly supports Darwin, which I've attempted to preserve in my implementation. I would appreciate someone with access to macOS verifying the build and runtime.

I like the additional CLI error-handling smoke tests and the exposure of the helper derivations through passthru in your implementation, and would be happy to incorporate those into mine. 

I've also noticed some of the review feedback here applies to my implementation as well, particularly the meta.description guidelines and the use of CMake helper functions in libfido2.nix.

Given the overlap, would you be open to consolidating our efforts around #585745? I'd also be happy to add you on the maintainer list if you're interested.

I'd appreciate your thoughts, as well as those of @SuperSandro2000, @magicquark and @Srylax, on how is the best way to proceed.

Thanks!
