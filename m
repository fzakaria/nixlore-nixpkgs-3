From: "eternaleye" <eternaleye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Always cross compile
Date: Wed, 09 May 2018 18:00:52 +0000
Message-ID: <21471.c387824196@nixpkgs.nixlore.dev>
In-Reply-To: <21471@nixpkgs.nixlore.dev>
References: <21471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21471#issuecomment-387824196
X-GitHub-Login: eternaleye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314: All the `DEFAULT_SRC_CONFIGURE_*` variables are set by individual packages. They aren't the _defaults for `src_configure`_; they allow packages to parameterize the _default implementation of `src_configure`_.

You probably want to look at the [definition of `econf`](https://git.exherbo.org/paludis/paludis.git/tree/paludis/repositories/e/ebuild/exheres-0/build_functions.bash?h=cross#n126) instead.
