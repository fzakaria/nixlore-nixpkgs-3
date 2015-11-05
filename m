From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R and OpenBLAS not buildable on MacOS X
Date: Thu, 05 Nov 2015 16:06:30 +0000
Message-ID: <10834.c154104158@nixpkgs.nixlore.dev>
In-Reply-To: <10834@nixpkgs.nixlore.dev>
References: <10834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10834#issuecomment-154104158
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@YPares The OpenBLAS issue you referenced is not the cause of the error here. That issue is about a failure of compile-time CPU detection, but we use dynamic architecture detection so there is no CPU detection at compile-time.

It looks like there is some problem with gfortran, maybe because we're using clang? I don't have access to a Darwin machine, so I can't test this, unfortunately.
