From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: don't sort link flags
Date: Fri, 27 Mar 2020 21:25:30 +0000
Message-ID: <83379.c605321799@nixpkgs.nixlore.dev>
In-Reply-To: <83379@nixpkgs.nixlore.dev>
References: <83379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83379#issuecomment-605321799
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 08:58 26.03.20, symphorien wrote:
> Here is a self contained repo which reproduces the bug. https://github.com/symphorien/link_order
> 
> I don't really know where to put it in nixpkgs.

Thanks!. I saw the example and it make somewhat sense. I am yet not
entirely sure I understand the issue that is being constructed there. I
guess it is the order in which they are registered during the build.rs
execution? That order must match the order symbols are being looked up
during runtime/linktime?

We have a bunch of buildRustCrate tests in
`pkgs/build-support/rust/build-rust-crate/tests`. I tried to make it
easy to construct these kinds of tests in there. I am happy to assist or
take the first blow on it. I just don't want to postpone testing this as
otherwise it will never happen :) (Speaking of experience).

I'll be available for most of the weekend via IRC/Twitter/… if you want
to chat about a potential implemention of the test.
