From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.wrapPython: fix makeWrapperArgs
Date: Mon, 23 Dec 2019 17:10:42 +0000
Message-ID: <76283.c568529392@nixpkgs.nixlore.dev>
In-Reply-To: <76283@nixpkgs.nixlore.dev>
References: <76283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76283#issuecomment-568529392
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ declare -a foo=(bar baz)
$ echo $foo
bar
$ declare -a bar=${foo[@]}
$ echo $bar
bar baz
$ declare -a bar=(${foo[@]})
$ echo $bar
bar
$ declare -a bar=("${foo[@]}")
$ echo $bar
bar
$ declare -a bar='("${foo[@]}")'
$ echo $bar
bar
$ qux='bar baz'
$ declare -a bar='("${qux[@]}")'
$ echo $bar
bar baz
$ declare -a bar='($qux)'
$ echo $bar
bar

```
