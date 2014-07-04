From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Something about PAM configuration makes nixops deploys fail
Date: Fri, 04 Jul 2014 22:39:16 +0000
Message-ID: <3179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3179
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Jul 04 22:20:01 universe sshd[6117]: Accepted publickey for root from 67.161.28.119 port 54351 ssh2: RSA 08:1e:0e:f0:1c:ce:d8:b2:d1:1e:ae:c2:4e:11:cd:54
Jul 04 22:20:01 universe sshd[6117]: pam_unix(sshd:session): session opened for user root by (uid=0)
Jul 04 22:20:03 universe sshd[6171]: error: PAM: Authentication failure for root from c-67-161-28-119.hsd1.ca.comcast.net
Jul 04 22:20:03 universe sshd[6171]: Connection closed by 67.161.28.119 [preauth]
```

The server accepts my public key and I get login, but then PAM complains. I am not sure what causes this. I think it's a nixos configuration; am reasonably confident it's not nixops' fault.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3179
