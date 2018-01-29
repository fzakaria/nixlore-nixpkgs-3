From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam module: enable pam_keyinit.so by default
Date: Mon, 29 Jan 2018 00:52:36 +0000
Message-ID: <30333.c361113175@nixpkgs.nixlore.dev>
In-Reply-To: <30333@nixpkgs.nixlore.dev>
References: <30333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30333#issuecomment-361113175
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian and Ubuntu only have it in a few PAM configs:

```
$ grep keyinit /etc/pam.d/ -R
/etc/pam.d/runuser:session		optional	pam_keyinit.so revoke
/etc/pam.d/runuser-l:session		optional	pam_keyinit.so force revoke
/etc/pam.d/sshd:session    optional     pam_keyinit.so force revoke
```

This can also be done with our NixOS PAM module.

Can somebody test that this is enough to make ecryptfs work?
