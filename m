From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libgit2: bump for bug fixes as well as security fixes
Date: Wed, 31 Oct 2018 18:06:19 +0000
Message-ID: <49494.c434790608@nixpkgs.nixlore.dev>
In-Reply-To: <49494@nixpkgs.nixlore.dev>
References: <49494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49494#issuecomment-434790608
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It likely can be made the default, although I'm not sure.

Quick grep suggests libgit2-glib may require the 0.26 version,
but perhaps that should be special-cased.

There may be other packages in similar situation, didn't check closely.

Regardless I'm not aware of a breakage-based reason it can't be default,
only that some packages need older version for presumably API reasons
and can be handled by specifying the 0.26 attribute
(which would be introduced).

Maybe give this a try and submit a PR? :)

On Wed, 31 Oct 2018 10:02:05 -0700, qolii <notifications@github.com> wrote:
> @dtzWill, quick question: what is the reason we can't move to 0.27 as default? IIRC, only 0.27 supports `libressl-2.7` and up. Does it break somethings?
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/49494#issuecomment-434764251Non-text part: text/html
