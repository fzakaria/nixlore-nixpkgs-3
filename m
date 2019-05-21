From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libglvnd, ocl-icd, vulkan-loader: Add /run/opengl-driver(-32) to RUNPATH.
Date: Tue, 21 May 2019 15:29:19 +0000
Message-ID: <60985.c494440922@nixpkgs.nixlore.dev>
In-Reply-To: <60985@nixpkgs.nixlore.dev>
References: <60985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60985#issuecomment-494440922
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issues begin when one tries to run a nix-env installed package with a different version of Nvidia or mesa_drivers than current system. Surely this is a flaky setting but we don't want to break it more than necessary. The same problem can happen if one has e.g. Nvidia beta drivers installed and runs a package which has your usual nvidia_x11 in its RUNPATH.

On May 21, 2019 6:26:03 PM GMT+03:00, Ambroz Bizjak <notifications@github.com> wrote:
>> I didn't mean libGL, rather any drivers themselves. Nvidia has this
>problem as I mentioned if one has nvidia_x11 in their RUNPATH for some
>reason, but also mesa_drivers. I think there were several cases where
>packages were linked to mesa_drivers or nvidia_x11 but I'll recheck
>this.
>
>Well I didn't see any issue with appending RUNPATH. For libglvnd and
>other dispatch libraries the only thing that matters is that `dlopen`
>will find libraries like `libGL_vendor` and there is only going to be
>one package that has those, due to the name.
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/60985#issuecomment-494439497

--
Nikolay.
