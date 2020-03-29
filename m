From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installShellFiles: Enhance installShellCompletion
Date: Sun, 29 Mar 2020 21:56:00 +0000
Message-ID: <83630.c605707940@nixpkgs.nixlore.dev>
In-Reply-To: <83630@nixpkgs.nixlore.dev>
References: <83630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83630#issuecomment-605707940
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot that was a feature of bash. However, trying it right now on macOS gets me
```
install: skipping file '/dev/fd/63', as it was replaced while being copied
```
So at the very least `installShellCompletion` would have to be changed to use something other than `install`. Curiously, `install -T <(echo hi) x` works just fine on NixOS, it's just macOS where it's failing.
