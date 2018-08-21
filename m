From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] numix-icon-theme: 2017-12-25 -> 18.07.17
Date: Tue, 21 Aug 2018 00:12:13 +0000
Message-ID: <45387.c414504999@nixpkgs.nixlore.dev>
In-Reply-To: <45387@nixpkgs.nixlore.dev>
References: <45387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45387#issuecomment-414504999
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like another instance of #39308, probably due to case conflicts:

```
$ ls -l $(find | sort --ignore-case | uniq --ignore-case --repeated --all-repeated)
lrwxrwxrwx 1 nixbld nixbld   18 Jan  1  1970 ./share/icons/Numix/16/mimetypes/application-vnd.ms-word.document.macroEnabled.12.svg -> wps-office-doc.svg
lrwxrwxrwx 1 nixbld nixbld   22 Jan  1  1970 ./share/icons/Numix/16/mimetypes/application-vnd.ms-word.document.macroenabled.12.svg -> application-msword.svg
lrwxrwxrwx 1 nixbld nixbld   12 Jan  1  1970 ./share/icons/Numix/16/mimetypes/text-x-R.svg -> text-x-r.svg
-rw-r--r-- 1 nixbld nixbld 1268 Jan  1  1970 ./share/icons/Numix/16/mimetypes/text-x-r.svg
lrwxrwxrwx 1 nixbld nixbld   18 Jan  1  1970 ./share/icons/Numix/22/mimetypes/application-vnd.ms-word.document.macroEnabled.12.svg -> wps-office-doc.svg
lrwxrwxrwx 1 nixbld nixbld   22 Jan  1  1970 ./share/icons/Numix/22/mimetypes/application-vnd.ms-word.document.macroenabled.12.svg -> application-msword.svg
lrwxrwxrwx 1 nixbld nixbld   12 Jan  1  1970 ./share/icons/Numix/22/mimetypes/text-x-R.svg -> text-x-r.svg
-rw-r--r-- 1 nixbld nixbld 1115 Jan  1  1970 ./share/icons/Numix/22/mimetypes/text-x-r.svg
lrwxrwxrwx 1 nixbld nixbld   12 Jan  1  1970 ./share/icons/Numix/24/mimetypes/text-x-R.svg -> text-x-r.svg
-rw-r--r-- 1 nixbld nixbld 1113 Jan  1  1970 ./share/icons/Numix/24/mimetypes/text-x-r.svg
lrwxrwxrwx 1 nixbld nixbld   18 Jan  1  1970 ./share/icons/Numix/32/mimetypes/application-vnd.ms-word.document.macroEnabled.12.svg -> wps-office-doc.svg
lrwxrwxrwx 1 nixbld nixbld   22 Jan  1  1970 ./share/icons/Numix/32/mimetypes/application-vnd.ms-word.document.macroenabled.12.svg -> application-msword.svg
lrwxrwxrwx 1 nixbld nixbld   12 Jan  1  1970 ./share/icons/Numix/32/mimetypes/text-x-R.svg -> text-x-r.svg
-rw-r--r-- 1 nixbld nixbld 1222 Jan  1  1970 ./share/icons/Numix/32/mimetypes/text-x-r.svg
lrwxrwxrwx 1 nixbld nixbld   12 Jan  1  1970 ./share/icons/Numix/48/mimetypes/text-x-R.svg -> text-x-r.svg
-rw-r--r-- 1 nixbld nixbld 1153 Jan  1  1970 ./share/icons/Numix/48/mimetypes/text-x-r.svg
lrwxrwxrwx 1 nixbld nixbld   18 Jan  1  1970 ./share/icons/Numix/64/mimetypes/application-vnd.ms-word.document.macroEnabled.12.svg -> wps-office-doc.svg
lrwxrwxrwx 1 nixbld nixbld   22 Jan  1  1970 ./share/icons/Numix/64/mimetypes/application-vnd.ms-word.document.macroenabled.12.svg -> application-msword.svg
lrwxrwxrwx 1 nixbld nixbld   12 Jan  1  1970 ./share/icons/Numix/64/mimetypes/text-x-R.svg -> text-x-r.svg
-rw-r--r-- 1 nixbld nixbld 1372 Jan  1  1970 ./share/icons/Numix/64/mimetypes/text-x-r.svg
```
This is currently an issue for Darwin.

Fixed by restricting to linux platforms.
