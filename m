From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `su` causes PAM error: "illegal module type: window=5"
Date: Tue, 24 Feb 2015 16:43:10 +0000
Message-ID: <6551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6551
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am experiencing the following PAM errors in my system log when I run `su`:

```
Feb 24 17:27:48 wizylap su[2892]: PAM (su) illegal module type: window=5
Feb 24 17:27:48 wizylap su[2892]: PAM pam_parse: expecting return value; [...usersfile=/etc/users.oath]
Feb 24 17:27:48 wizylap su[2892]: PAM (su) no module name supplied
Feb 24 17:27:48 wizylap su[2892]: PAM (su) illegal module type: window=5
Feb 24 17:27:48 wizylap su[2892]: PAM pam_parse: expecting return value; [...usersfile=/etc/users.oath]
Feb 24 17:27:48 wizylap su[2892]: PAM (su) no module name supplied
```

It seems to have been caused by 4e9990196104eb670d3e5108bde0666575b0f47e

@viric?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6551
