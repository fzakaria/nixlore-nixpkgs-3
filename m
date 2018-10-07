From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: glXChooseVisual failed
Date: Sun, 07 Oct 2018 18:09:17 +0000
Message-ID: <47932.c427674017@nixpkgs.nixlore.dev>
In-Reply-To: <47932@nixpkgs.nixlore.dev>
References: <47932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47932#issuecomment-427674017
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got this after rebasing on master.  I believe the problem is outside of the steam packages, because I updated those first and it still worked.

I'll try to find some time to bisect it, but I know this much so far:

```
git bisect bad 938a0ddf4a05137907ac019a793c26a29b13a1b9
git bisect good 09c6755175c896c76fa0afb8761fcf6ea441b882
```

If anyone narrows it down more, please let me know.
