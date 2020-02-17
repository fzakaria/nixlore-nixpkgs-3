From: "Calvin-L" <Calvin-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc7 libstdc++ on darwin fails to compile
Date: Mon, 17 Feb 2020 21:18:17 +0000
Message-ID: <73319.c587162197@nixpkgs.nixlore.dev>
In-Reply-To: <73319@nixpkgs.nixlore.dev>
References: <73319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73319#issuecomment-587162197
X-GitHub-Login: Calvin-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New hypothesis: this issue is specific to MacOS 10.15 (Catalina). The 10.15 system libraries include `aligned_alloc` while the 10.14 and earlier libraries do not:

```
~/Desktop $ fgrep -r aligned_alloc /Library/Developer/CommandLineTools/SDKs/MacOSX10.14.sdk/usr       
~/Desktop $ fgrep -r aligned_alloc /Library/Developer/CommandLineTools/SDKs/MacOSX10.15.sdk/usr
/Library/Developer/CommandLineTools/SDKs/MacOSX10.15.sdk/usr/include/malloc/_malloc.h:void    *aligned_alloc(size_t __alignment, size_t __size) __result_use_check __alloc_size(2) __OSX_AVAILABLE(10.15) __IOS_AVAILABLE(13.0) __TVOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0);
[...many more results omitted...]
```

Ultimately, I think the problem is a disagreement between the version 10.12 headers that Nix uses and the actual binary API offered by the system libraries. GCC fails to build because `aligned_alloc` is linkable but not present in the headers.
