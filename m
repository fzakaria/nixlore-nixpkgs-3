From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-icon-theme: 2017-02-13 -> 2017-11-20
Date: Sat, 13 Jan 2018 11:56:27 +0000
Message-ID: <33801.c357429520@nixpkgs.nixlore.dev>
In-Reply-To: <33801@nixpkgs.nixlore.dev>
References: <33801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33801#issuecomment-357429520
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so. I have recursively listed all file names and counted characters with code not in the range 0 to 127. The result is 0.
``` c
#include <stdio.h>
int main(void) {
   int c;
   int counter = 0;
   while ((c = getchar()) != EOF)
      if (c < 0 || c > 127)
         counter++;
   printf("total: %i\n", counter);
   return 0;
}
```
```
$ find | ./checkfilenames
total: 0
```
