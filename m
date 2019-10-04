From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxxabi: don't depend on libunwind
Date: Fri, 04 Oct 2019 14:05:02 +0000
Message-ID: <70321.c538411358@nixpkgs.nixlore.dev>
In-Reply-To: <70321@nixpkgs.nixlore.dev>
References: <70321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70321#issuecomment-538411358
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill feel free to revert. I fixed libunwind when trying to fix the static builds for libcxx and libcxxabi which depend on it; when I figured out neither actually needed libunwind I decided to save someone else's time who might try to fix libunwind first.

In the end I'm not using any of these and use llvm's libunwind directly.
