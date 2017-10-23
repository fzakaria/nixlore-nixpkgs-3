From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clang can't find C++ header files
Date: Mon, 23 Oct 2017 20:20:28 +0000
Message-ID: <30670.c338784266@nixpkgs.nixlore.dev>
In-Reply-To: <30670@nixpkgs.nixlore.dev>
References: <30670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30670#issuecomment-338784266
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 After more thought, I'd say what seems a good solution to me is:

```
clang-unwrapped = oldPkgs.clang;
clang = ccWithPackages clang-unwrapped [];
```

, and `stdenv` uses `clang-unwrapped`. What do you think of it?
