From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `su` causes PAM error: "illegal module type: window=5"
Date: Tue, 24 Feb 2015 16:52:02 +0000
Message-ID: <6551.c75794871@nixpkgs.nixlore.dev>
In-Reply-To: <6551@nixpkgs.nixlore.dev>
References: <6551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6551#issuecomment-75794871
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look what happens when I run this:

```
# cat /etc/pam.d/* | grep window
 window=5 usersfile=/etc/users.oath
 window=5 usersfile=/etc/users.oath
 window=5 usersfile=/etc/users.oath
(...)
```

It seems to have been a typo in the commit. This should probably fix it:

``` diff
-              "auth sufficient ${pkgs.oathToolkit}/lib/security/pam_oath.so"} window=5 usersfile=/etc/users.oath
+              "auth sufficient ${pkgs.oathToolkit}/lib/security/pam_oath.so window=5 usersfile=/etc/users.oath"}
```
