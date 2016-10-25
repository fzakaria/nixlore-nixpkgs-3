From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-c++: added support of libcxx with clang
Date: Tue, 25 Oct 2016 09:43:46 +0000
Message-ID: <19832.c255988016@nixpkgs.nixlore.dev>
In-Reply-To: <19832@nixpkgs.nixlore.dev>
References: <19832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19832#issuecomment-255988016
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the right stdenv: `libcxxStdenv`.

It's defined as:

```
  libcxxStdenv = stdenvAdapters.overrideCC stdenv (clangWrapSelf llvmPackages.clang-unwrapped);
```

so you can add your own with a different llvmPackages version.
