From: "mbrock" <mbrock@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailutils fails to build on master
Date: Wed, 19 Jul 2017 07:08:24 +0000
Message-ID: <27475.c316293019@nixpkgs.nixlore.dev>
In-Reply-To: <27475@nixpkgs.nixlore.dev>
References: <27475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27475#issuecomment-316293019
X-GitHub-Login: mbrock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that the `utils.sh` thing (`expandResponseParams`) only sometimes fails...
```configure:25194: checking whether getopt is POSIX compatible
configure:25297: gcc -o conftest -g -O2   conftest.c  >&5
configure:25301: $? = 0
configure:25307: ./conftest
configure:25311: $? = 0
configure:25329: result: yes
configure:25337: checking for working GNU getopt function
configure:25420: gcc -o conftest -g -O2   conftest.c  >&5
/nix/store/wwmqxwrcn2sd65l7y8kzck4gk4cir4mn-gcc-wrapper-5.4.0/nix-support/utils.sh: line 32: syntax error near unexpected token `<'
configure:25424: $? = 2
configure: program exited with status 2
```
