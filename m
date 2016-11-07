From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mk wrapper fixes
Date: Mon, 07 Nov 2016 13:53:50 +0000
Message-ID: <19328.rc86778659@nixpkgs.nixlore.dev>
In-Reply-To: <19328.rc82507358@nixpkgs.nixlore.dev>
References: <19328@nixpkgs.nixlore.dev> <19328.rc82507358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19328#discussion_r86778659
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
> @@ -1,8 +1,28 @@
> +# construct an executable file that wraps the actual executable

Because documentation should always be as close a possible to the actual source code. _Especially_ symbol-level documentation.
It won’t be changed until the next time this function is modified, and this is going to trigger a MR anyway.

So the documentation in this PR should be reviewed thoroughly and then no mass rebuilds will be necessary (also multiple mass rebuilds can be bundled together).
