From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm_{6,7}: enable BPF target, fix bcc
Date: Mon, 14 Jan 2019 03:30:55 +0000
Message-ID: <53920.c453895101@nixpkgs.nixlore.dev>
In-Reply-To: <53920@nixpkgs.nixlore.dev>
References: <53920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53920#issuecomment-453895101
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, 13 Jan 2019 19:15:13 -0800, John Ericson <notifications@github.com> wrote:
> Ericson2314 commented on this pull request.
>
>
>
> >  , enableSharedLibraries ? true
> +# Mesa requires AMDGPU target
> +# BPF is used by bcc
> +, enableTargets ? [ stdenv.hostPlatform stdenv.targetPlatform "AMDGPU" "BPF" ]
> +, enablePFM ? !stdenv.isDarwin
>
> Is this used? Looks like a copy-pasta.

Yikes, good catch ty.  Fixed!

>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/53920#pullrequestreview-192009410Non-text part: text/html
