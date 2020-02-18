From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: decorator: fix Python 2 build
Date: Tue, 18 Feb 2020 17:10:20 +0000
Message-ID: <80435.rc380812950@nixpkgs.nixlore.dev>
In-Reply-To: <80435.rc380771676@nixpkgs.nixlore.dev>
References: <80435@nixpkgs.nixlore.dev> <80435.rc380771676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80435#discussion_r380812950
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/decorator/tests.patch b/pkgs/development/python-modules/decorator/tests.patch
> @@ -0,0 +1,15 @@
> [...]
> + @decorator
> + def warn_slow(func, duration=0, *args, **kwargs):
> +-    t0 = time.time()
> +     res = func(*args, **kwargs)
> +-    dt = time.time() - t0
> +-    if dt >= duration:
> ++    if duration == 0:
> +         print('%s is slow' % func.__name__)

Oh, right, it's an old patch, but then I realized this patch doesn't work because there was already one in the repository (I based the patch on `decorator`'s master), thinking the issue was that time went backwards (it's not monotonic timer after all, but it turned out to be something much simpler), but forgot to remove it.
