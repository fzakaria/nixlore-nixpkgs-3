From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libglvnd, ocl-icd, vulkan-loader: Add /run/opengl-driver(-32) to RUNPATH.
Date: Mon, 20 May 2019 21:13:14 +0000
Message-ID: <60985.c494153155@nixpkgs.nixlore.dev>
In-Reply-To: <60985@nixpkgs.nixlore.dev>
References: <60985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60985#issuecomment-494153155
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nah, my idea is to make it non-propagating and only add it to libglvnd and friends. I just feel we'll have more derivations we'd need to fix so we want to factor out the code.

EDIT: Sorry, I thought I'd answer in thread if I reply by mail :D

On May 20, 2019 11:50:22 PM GMT+03:00, Ambroz Bizjak <notifications@github.com> wrote:
>ambrop72 commented on this pull request.
>
>
>
>> @@ -80,6 +81,16 @@ stdenv.mkDerivation rec {
>   --prefix PYTHONPATH : ${pythonPackages.numpy}/${python.sitePackages}
>     '';
>
>+  # Set RUNPATH so that libcuda and libnvrtc in
>/run/opengl-driver(-32)/lib can be
>
>Is it really a good idea to add that RPATH entry to all binaries (once
>you include the hook)? I remember being bothered by some other hooks,
>like rpath stripping, not being configurable in that respect.
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/60985#discussion_r285762966

--
Nikolay.
