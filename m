From: "husnoo" <husnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cartopy cannot find geos library
Date: Fri, 14 Apr 2017 19:48:05 +0000
Message-ID: <24805.c294223098@nixpkgs.nixlore.dev>
In-Reply-To: <24805@nixpkgs.nixlore.dev>
References: <24805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24805#issuecomment-294223098
X-GitHub-Login: husnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, thank you :-)

On 14 April 2017 at 18:55, Frederik Rietdijk <notifications@github.com>
wrote:

> Ah yes, now I see. Shapely has a function load_dll which loads a shared
> library. It first tries to find the library name, and then it checks the
> list of fallback names. Looking at the patch we have in Nixpkgs we pass the
> full library via the list of fallback names. That's why it fails initially
> but can be found afterall.
>
> So, that means your issue *is* solved so now I can close this :)
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/24805#issuecomment-294202170>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/ACybSjzori7zGPzsLb8M9gnVUV2MhXtYks5rv7L1gaJpZM4M5VYU>
> .
>
