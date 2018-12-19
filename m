From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] [WIP] deepin: updates, new packages and fixes
Date: Wed, 19 Dec 2018 03:15:37 +0000
Message-ID: <52403.rc242780300@nixpkgs.nixlore.dev>
In-Reply-To: <52403.rc242599872@nixpkgs.nixlore.dev>
References: <52403@nixpkgs.nixlore.dev> <52403.rc242599872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52403#discussion_r242780300
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/setup-hook.sh b/pkgs/desktops/deepin/setup-hook.sh
> @@ -0,0 +1,33 @@
> +# Helper functions for deepin packaging

There are at least two ways of fixing some of the hard coded paths for binaries:
- fix its path (`/usr/bin/dde-file-manager` becomes `${dde-file-manager}/bin/dde-file-manager` in `deepin-screenshot`, for instance); it may result in an additional run time dependency
- remove the directory, leaving only the file name (`/usr/bin/dde-file-manager` becomes `dde-file-manager`); it will work only if the directory is in `$PATH`, and the dependency may have to be explicitly installed

Some days ago someone told me on IRC that the first approach is better. But I am not sure of that, because sometimes the dependency may be optional and costly. Nonetheless I have adopted it.

Any opinions?
