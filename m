From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tensorflow 1.9.0: libforestprotos.so: cannot open shared object file
Date: Fri, 21 Sep 2018 11:12:07 +0000
Message-ID: <46841.c423497513@nixpkgs.nixlore.dev>
In-Reply-To: <46841@nixpkgs.nixlore.dev>
References: <46841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46841#issuecomment-423497513
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for debugging this!

The tensorflow 1.10.1 PR has been queued for a very long time now. You may
have a better chance with a separate PR.

On Fri, Sep 21, 2018 at 11:49 AM baracoder <notifications@github.com> wrote:

> @jyp <https://github.com/jyp> thank you for the help.
> I have added contrib/tensor_forest to the rpath and it is working
> master...baracoder:tf-fix-contrib
> <https://github.com/NixOS/nixpkgs/compare/master...baracoder:tf-fix-contrib>
>
> Would you add it to your pull request for tensorflow 1.10.1 or should it
> be a different pull request?
>
> I have checked for any other missing libraries with
>
> find /nix/store/pns825s1pbqkihavqi6cmclhb6mv64xn-python3.6-tensorflow-1.9.0/ -iname '*.so*' -exec bash -c 'echo {} ; ldd {}' \;|grep -C 6 'not found'
>
> There is libnvinfer.so.4 missing, it is nowhere on my system, but I don't
> know what the effect of it is.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/46841#issuecomment-423478277>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AABsYxLsQ8v17wIVqUygYnxY_hdtCPBRks5udLY9gaJpZM4WuOpz>
> .
>
