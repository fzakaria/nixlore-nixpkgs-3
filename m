From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zsh-5.4.2 eats unterminated line in command output
Date: Thu, 05 Oct 2017 10:39:59 +0000
Message-ID: <30121.c334427796@nixpkgs.nixlore.dev>
In-Reply-To: <30121@nixpkgs.nixlore.dev>
References: <30121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30121#issuecomment-334427796
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I can reproduce it here, too.

Another strange thing: 
```
$> echo -n"abc\ndef"
-nabc
def
$> echo "abc\ndef" 
abc
def
$> echo -E "abc\ndef" 
abc\ndef
```

Maybe things of `echo` builtin?
