From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-icon-theme: init at 15.12.52
Date: Thu, 01 Mar 2018 10:08:08 +0000
Message-ID: <36142.c369542655@nixpkgs.nixlore.dev>
In-Reply-To: <36142@nixpkgs.nixlore.dev>
References: <36142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36142#issuecomment-369542655
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Counting the number of unique file names on linux with and without conversion to lowercase in fact does not give the same result:

```
$ pwd
/tmp/deepin-icon-theme-15.12.52

$ find | wc -l                                                                                                                             
6031

$ find | sort -u | wc -l                                                                                                                                                    
6031

$ find | sed 's/[[:upper:]]/\l&/g' | wc -l
6031

$ find | sed 's/[[:upper:]]/\l&/g' | sort -u | wc -l
6029

$ ls -l $(find | sort --ignore-case | uniq --ignore-case --repeated --all-repeated)                                                                                         
-rw-rw-r-- 1 romildo romildo 8990 Nov 29 03:29 ./deepin/apps/48/texmacs.svg
-rw-rw-r-- 1 romildo romildo 7855 Nov 29 03:29 ./deepin/apps/48/TeXmacs.svg
-rw-rw-r-- 1 romildo romildo 8990 Nov 29 03:29 ./Sea/apps/scalable/texmacs.svg
-rw-rw-r-- 1 romildo romildo 7855 Nov 29 03:29 ./Sea/apps/scalable/TeXmacs.svg
```
