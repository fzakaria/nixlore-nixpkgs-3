From: "jcf" <jcf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Platform-specific git credential helper is not installed on OS X
Date: Sat, 23 Apr 2016 17:10:07 +0000
Message-ID: <14933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14933
X-GitHub-Login: jcf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Git includes a number of credential storage systems. On OS X there's a Keychain-based store that uses the encrypted login keychain to keep track of sensitive credentials.

https://git-scm.com/book/en/v2/Git-Tools-Credential-Storage
https://help.github.com/articles/updating-credentials-from-the-osx-keychain/

The implementation is written in C, and can be found in `share/git/contrib/credential/osxkeychain`.

```
total 12K
-r--r--r-- 1 jcf wheel   27 Jan  1  1970 .gitignore
-r--r--r-- 1 jcf wheel  420 Jan  1  1970 Makefile
-r--r--r-- 1 jcf wheel 3.8K Jan  1  1970 git-credential-osxkeychain.c
```

If we could change the git expression to `make`, and install the credential helper on OS X that would be amazing!
### Steps to reproduce

Install git on OS X.

``` sh
nix-env -i git
```

Set your credential helper to use the built-in osxkeychain method included with git.

``` sh
cat ~/.gitconfig
[credential]
    helper = osxkeychain
```

Try pushing or pulling from an HTTPS GitHub repo where authentication is required.

```
Pushing to https://github.com/jcf/dotfiles
git: 'credential-osxkeychain' is not a git command. See 'git --help'.
Username for 'https://github.com': Password for 'https://jcf@github.com': 
git: 'credential-osxkeychain' is not a git command. See 'git --help'.
remote: Invalid username or password.
fatal: Authentication failed for 'https://github.com/jcf/dotfiles/'
```
## Technical details
- System: Darwin mbp.local 15.4.0 Darwin Kernel Version 15.4.0: Fri Feb 26 22:08:05 PST 2016; root:xnu-3248.40.184~3/RELEASE_X86_64 x86_64 i386 MacBookPro11,5 Darwin
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre-git"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14933
