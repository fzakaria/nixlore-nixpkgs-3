From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcef: init at 51.0.2704.47-1414
Date: Sat, 28 May 2016 20:02:49 +0000
Message-ID: <15648.c222327134@nixpkgs.nixlore.dev>
In-Reply-To: <15648@nixpkgs.nixlore.dev>
References: <15648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15648#issuecomment-222327134
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About Unity: Yes we can, but there's a problem -- I cannot understand how can we actually find "commit number" which serves as libcef's version. From the code they calculate this with `git rev-list --count HEAD`, but the numbers that I get are a lot smaller than returned by Unity 3D's libcef, even while we can check the bundled Chromium version and definitely conclude that it's older. I suppose that it should be calculated with some different way.

But this won't help us because Unity requires such an old libcef that it doesn't support user namespaces at all (they were included in chromium 43 [IIUC](https://bugs.chromium.org/p/chromium/issues/detail?id=312380) (see MovedFrom), and Unity bundles 37).
