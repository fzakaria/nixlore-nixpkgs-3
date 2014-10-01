From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vulnerable to CVE-2014-7186
Date: Wed, 01 Oct 2014 22:06:54 +0000
Message-ID: <4299.c57548233@nixpkgs.nixlore.dev>
In-Reply-To: <4299@nixpkgs.nixlore.dev>
References: <4299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4299#issuecomment-57548233
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With commit aafca4dd5109e796db742eab1788ff6a5f279f31, here are my results:

```
$ ./bashcheck 
Testing /run/current-system/sw/bin/bash ...
GNU bash, version 4.2.50(1)-release (x86_64-unknown-linux-gnu)

Not vulnerable to CVE-2014-6271 (original shellshock)
Not vulnerable to CVE-2014-7169 (taviso bug)
Not vulnerable to CVE-2014-7186 (redir_stack bug)
Test for CVE-2014-7187 not reliable without address sanitizer
Vulnerable to CVE-2014-6277 (lcamtuf bug #1) [no patch]
Vulnerable to CVE-2014-6278 (lcamtuf bug #2) [prefix/%%-suffix]
Variable function parser inactive, likely safe from unknown parser bugs
```

I will update the bug title to reflect the new results.
