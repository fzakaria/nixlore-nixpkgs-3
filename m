From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handle -nostdinc++ properly in cc-wrapper.sh
Date: Tue, 16 Aug 2016 14:41:47 +0000
Message-ID: <17769.c240123239@nixpkgs.nixlore.dev>
In-Reply-To: <17769@nixpkgs.nixlore.dev>
References: <17769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17769#issuecomment-240123239
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We pass those flags to GCC, too, which will remove libc. It works like this:
1. GCC has a hardcoded path to glibc via `--with-native-system-header-dir`. It will handle its removal itself;
2. But it doesn't know about path to C++ library. We handle this in wrapper, both for `--nostdinc` and `-nostdinc++`.
