From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brscan4 scanimage segfault
Date: Thu, 09 Apr 2020 16:01:03 +0000
Message-ID: <84819.c611608594@nixpkgs.nixlore.dev>
In-Reply-To: <84819@nixpkgs.nixlore.dev>
References: <84819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84819#issuecomment-611608594
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excellent, I should try to look into this for brscan4 issue when I get some free time, I am still using a 19.09 system here, so someone might have updated the package, or one of its dependencies. 

As to the remaining segfault you observe with brscan3, here are some things you might want to check for each binaries:

 -  `ldd my-brscan-pkg-binary`

    Ensure that all elf dependencies are found.

 -  `strings my-brscan-pkg-binary | grep -i /opt-or-some-other-command-bin-prefix-on-other-linuses`
    The goal here is to find calls to binaries that need to be patched.

 -  A similar search in the package's scripts (often time this is perl) has to be done too.


Otherwise, try to run your `scanimage` command under `strace` might help you better understand what is occurring (immediatly before the segfault occurs). 

If i remember well, I also was forced to build some c wrapper to redirect system calls for binaries that could not get patched. However details are not fresh as this was a long time ago.
