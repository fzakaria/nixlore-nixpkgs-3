From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia module: set LD_LIBRARY_PATH
Date: Mon, 02 Sep 2019 17:46:36 +0000
Message-ID: <67893.c527213476@nixpkgs.nixlore.dev>
In-Reply-To: <67893@nixpkgs.nixlore.dev>
References: <67893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67893#issuecomment-527213476
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, my fault - I mentioned you here only after I noticed you already patched some software.

My problem is specifically with CUDA: addOpenGLRunpath is a burden to use for all CUDA applications, and it may be very difficult to do correctly (I especially fear stuff linking against libcuda because it will lead to hard to debug errors when driver versions are different).

Regarding number of CUDA users - I think that amongst people with nvidia GPUs it's actually a pretty frequent usecase, as a lot of random software makes use of it (ml libraries, blender, cryptominers, mpv, games etc.), and we only revert this flag back for Nvidia users.

There are also possible edge cases like people dlopening libcuda from interpreters like Python, but there's not a single case that I know of.

Overall my point is - sadly we don't have a single entry point, so instead of plugging holes let's use the sledgehammer.

On September 2, 2019 8:27:17 PM GMT+03:00, Ambroz Bizjak <notifications@github.com> wrote:
>Also, if we keep the `LD_LIBRARY_PATH` for 19.09 and backport
>`addOpenGLRunpath` fixes to 19.09, then the "older applications not
>working without LD_LIBRARY_PATH" problem will not be after the upgrade
>to the next release, where `LD_LIBRARY_PATH` finally disappears,
>assuming one is not using applications older than 19.09.
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/67893#issuecomment-527210443

--
Nikolay.
