From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nginx: non-HTTPS vhosts are broken
Date: Mon, 11 Mar 2019 01:16:01 +0000
Message-ID: <57324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57324
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

04425c62230a1c8e60e61c9c0d4c564d40ebd263 broke all of my nginx vhosts that serve content on port 80 and do not automatically redirect the client to port 443. This includes all of my sites that use auto-ACME renewal from Let's Encrypt.

Listen directives that used to look like this:

```listen 0.0.0.0:80 ;```

now look like this:

```listen 0.0.0.0:80 http2 ;```

Clients such as `wget` and the Let's Encrypt certbot don't seem to support/expect http2 on port 80.

To confirm that this is the issue, I've disabled the nginx NixOS module from nixpkgs master and replaced it with a version identical to the NixOS module prior to 04425c62230a1c8e60e61c9c0d4c564d40ebd263, and port 80 vhosts work again.

[edit for clarity]

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57324
