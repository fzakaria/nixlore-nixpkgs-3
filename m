From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Sat, 31 Aug 2019 14:56:16 +0000
Message-ID: <65041.c526836941@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-526836941
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wavewave
You use the libtorch-library not using C++11ABI, because the error includes `std::basic_string`.
> c10::Error::Error(c10::SourceLocation, std::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)

If you use the libtorch-library using C++11ABI, the error includes `std::__cxx11::basic_string`.
We have to use the same ABI for both libtorch and hasktorch.

> https://discuss.pytorch.org/t/issues-linking-with-libtorch-c-11-abi/29510
Thank you for sharing important issues.

When we change libtorch-links of https://github.com/stites/pytorch-world/blob/unstable/libtorch/release.nix#L19 into the issues' one, we have to change `-D_GLIBCXX_USE_CXX11_ABI` of compiler-option, too.
