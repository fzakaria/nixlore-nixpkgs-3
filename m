From: "user318" <user318@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ssh server secure configuration
Date: Fri, 16 Jan 2015 22:35:09 +0000
Message-ID: <5809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5809
X-GitHub-Login: user318
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, by default only DSA and ECDSA host keys are generated for ssh server. But this schemes are considered less secure than RSA or ED25519.
This is good overview article:
https://stribika.github.io/2015/01/04/secure-secure-shell.html
Points there are:
- DSA have weak 1024-bit key
- ECDSA is using suspicious curve

This is interesting too:
http://security.stackexchange.com/questions/5096/rsa-vs-dsa-for-ssh-authentication-keys
It referes that DSA and ECDSA keys in some situation can lead to leakage of private key.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5809
