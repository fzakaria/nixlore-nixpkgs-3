From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [WIP] tensorflow: re-enable build from source
Date: Tue, 16 Jul 2019 19:30:03 +0000
Message-ID: <63616.rc304082342@nixpkgs.nixlore.dev>
In-Reply-To: <63616@nixpkgs.nixlore.dev>
References: <63616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63616#discussion_r304082342
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/cpython/2.7/importrename.patch b/pkgs/development/interpreters/python/cpython/2.7/importrename.patch
> @@ -0,0 +1,80 @@
> [...]
> +-    fp = open_exclusive(cpathname, mode);
> ++    /* Under POSIX, we first write to a tmp file and then take advantage
> ++       of atomic renaming. */
> ++
> ++    /* first construct the filename with a .tmp suffix */
> ++    cpathname_tmp = PyMem_MALLOC(strlen(cpathname) + 5);
> ++    if (cpathname_tmp == NULL) {
> ++        PyErr_Clear();

Indeed, we need to clear the error here because this function is okay to fail. I updated my patch.

I didn't use `goto` because the original author preferred less control flow and I wanted to keep the original patch's spirit.
