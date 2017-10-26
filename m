From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: add flags for efficent math on CPU
Date: Thu, 26 Oct 2017 05:52:54 +0000
Message-ID: <30786.c339559079@nixpkgs.nixlore.dev>
In-Reply-To: <30786@nixpkgs.nixlore.dev>
References: <30786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30786#issuecomment-339559079
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely it will crash with 'bus error' or somesuch.

Cheers,
JP.

On Wed, Oct 25, 2017 at 10:10 PM, Jörg Thalheim <notifications@github.com>
wrote:

> *@Mic92* commented on this pull request.
> ------------------------------
>
> In pkgs/development/python-modules/tensorflow/default.nix
> <https://github.com/NixOS/nixpkgs/pull/30786#discussion_r146972545>:
>
> > @@ -7,6 +7,9 @@
>  , cudaSupport ? false, nvidia_x11 ? null, cudatoolkit ? null, cudnn ? null
>  # Default from ./configure script
>  , cudaCapabilities ? [ "3.5" "5.2" ]
> +, sse42Support ? false
> +, avx2Support ? false
> +, fmaSupport ? false
>
> What happens if this is enabled, but not supported by the hardware? Would
> it still works?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/30786#pullrequestreview-71995931>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AABsYziGAzToQkugrpvoHJHRmkPMtb_Uks5sv5WrgaJpZM4QFqAn>
> .
>
