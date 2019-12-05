From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oq: init at 1.0.2
Date: Thu, 05 Dec 2019 15:23:40 +0000
Message-ID: <75042.r327632305@nixpkgs.nixlore.dev>
In-Reply-To: <75042@nixpkgs.nixlore.dev>
References: <75042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75042#pullrequestreview-327632305
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Things tested:

- Builds on x86_64-linux (NixOS) OK
- Tested basic usage of  `oq` binary : Fails at parsing xml:
```
echo -e "person:\n name: Sandy\n number: 42\n" | ./oq/bin/oq -i yaml -o xml --xml-root person .person | ./oq/bin/oq -i xml -o json
Invalid input format: 'xml'
Failed to raise an exception: END_OF_STACK
[0x456bd6] ???
[0x4077fb] __crystal_raise +43
[0x420525] ???
[0x40a2b3] main +147
[0x7f225f1b8b8e] __libc_start_main +238
[0x40483a] _start +42
[0x0] ???

```
Result of `nix-review pr 75042` [1](https://github.com/Mic92/nix-review)

  1 package were build:
- oq
