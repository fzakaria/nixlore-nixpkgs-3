From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stown: 1.2.1 -> 1.3.1
Date: Sun, 20 Dec 2026 19:15:53 +0000
Message-ID: <600998.c7892879475@nixpkgs.nixlore.dev>
In-Reply-To: <600998@nixpkgs.nixlore.dev>
References: <600998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600998#issuecomment-7892879475
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220191553.FTL455r7xOtzZ3rfZpocmTrqCzEC1QpKPdPzVIgTFTA@z>

I tested the program with:
```
mkdir a b && touch a/file
stown b a
stown -a unlink b a
ls -l b
```
end up with `lrwxrwxrwx 1 sigmanificient users 9 Dec 20 22:13 file -> ../a/file` which is no the case for `1.2.1` and seems like a bug
