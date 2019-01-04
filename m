From: "hansjoergschurr" <hansjoergschurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kakoune: Unicode characters are broken on recent version
Date: Fri, 04 Jan 2019 17:53:07 +0000
Message-ID: <52725.c451517929@nixpkgs.nixlore.dev>
In-Reply-To: <52725@nixpkgs.nixlore.dev>
References: <52725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52725#issuecomment-451517929
X-GitHub-Login: hansjoergschurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After upgrading everything to 18.09 the problem disappeared. As discussed in the referenced issue (and issues referenced there) the problem might have been related to the glibc version. 
`strace kak` printed:
````
open("/nix/store/hwwqshlmazzjzj7yhrkyjydxamvvkfd3-glibc-2.26-131/lib/locale/en_CA.UTF-8/LC_TIME", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/hwwqshlmazzjzj7yhrkyjydxamvvkfd3-glibc-2.26-131/lib/locale/en_CA.utf8/LC_TIME", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/hwwqshlmazzjzj7yhrkyjydxamvvkfd3-glibc-2.26-131/lib/locale/en_CA/LC_TIME", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
````
while 
````
$ echo $LOCALE_ARCHIVE 
/run/current-system/sw/lib/locale/locale-archive
$ file -d /run/current-system/sw/lib/locale
/run/current-system/sw/lib/locale: symbolic link to /nix/store/cah17w88csqwgaicdkjs65w8g0ss3yq1-glibc-locales-2.27/lib/locale
````

While this solves the problem for me, I'm not sure if this is enough to close the issue, since the problem persists for users wanting to use the 18.03 and 18.09 channel at the same time.
