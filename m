From: "snaar" <snaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lesspipe: add missing dependency on 'file'
Date: Mon, 23 Jul 2018 18:40:01 +0000
Message-ID: <43985.c407159532@nixpkgs.nixlore.dev>
In-Reply-To: <43985@nixpkgs.nixlore.dev>
References: <43985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43985#issuecomment-407159532
X-GitHub-Login: snaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for help. Using "--pure" with nix-shell also uncovered dependency on tput from ncurses, which I added.

I still need help though: while it works now, lesspipe.sh tries to print helpful error message referencing to itself and ends up printing something like:
```
$ ./result/bin/lesspipe.sh 
LESSOPEN="|/nix/store/b910wzmz5xqfv0i9xapwls8ira5vi0kh-lesspipe-1.82/bin/.lesspipe.sh-wrapped %s"
export LESSOPEN
```
It should instead refer to the unwrapped version of itself. What is the typical way to handle it? One way I can see right now is to do patching of the lesspipe.sh itself to replace references to 'file' with references to '${file}/bin/file' instead of the wrapProgram step. That seems somewhat fragile. Is there any other canonical way?
