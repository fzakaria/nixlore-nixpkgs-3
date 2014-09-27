From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bash vulnerable to CVE-2014-7186
Date: Sat, 27 Sep 2014 22:43:32 +0000
Message-ID: <4299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4299
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and possibly CVE-2014-7187 and CVE-2014-6277.

See the result from running https://github.com/hannob/bashcheck based on a recent commit of nixpkgs (master branch):
```
$ ./bashcheck 
bash: warning: x: ignoring function definition attempt
bash: error importing function definition for `x'
Not vulnerable to CVE-2014-6271 (original shellshock)
Not vulnerable to CVE-2014-7169 (taviso bug)
./bashcheck: line 18:  8544 Segmentation fault      bash -c "true $(printf '<<EOF %.0s' {1..79})" 2> /dev/null
Vulnerable to CVE-2014-7186 (redir_stack bug)
Test for CVE-2014-7187 not reliable without address sanitizer
Variable function parser still active, likely vulnerable to yet unknown parser bugs like CVE-2014-6277 (lcamtuf bug)
```
I think there are no official fixes released for these yet, but it's worth to keep an eye on this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4299
