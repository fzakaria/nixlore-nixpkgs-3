From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-new: mktextfm: mf command not found
Date: Sun, 14 Aug 2016 15:54:42 +0000
Message-ID: <17717.c239680910@nixpkgs.nixlore.dev>
In-Reply-To: <17717@nixpkgs.nixlore.dev>
References: <17717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17717#issuecomment-239680910
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it is better to remove `mktex*` from envs without `metafont`. As far as I know, all of `mktex*` are used for font generations. E.g., `mktextfm` converts font to tfm format that would be placed in local cache. LaTeX can use them on the fly (that's why some document compilations may fail). It may confuse users that commands are presented but does not work. However, I thouhgt that `scheme-full` includes `metafont` package, but it does not.
