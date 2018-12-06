From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] GCE OSLogin module: init
Date: Thu, 06 Dec 2018 15:34:17 +0000
Message-ID: <51566.c444912928@nixpkgs.nixlore.dev>
In-Reply-To: <51566@nixpkgs.nixlore.dev>
References: <51566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51566#issuecomment-444912928
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so far, logging in using the snakeoil ssh keys works, but there is some pam weirdness going on:

```
server# [   11.598934] systemd[1]: Starting User Manager for UID 1009719691...
server# [   11.626640] systemd[851]: PAM unable to resolve symbol: pam_sm_authenticate
server# [   11.628612] systemd[851]: PAM unable to resolve symbol: pam_sm_setcred
server# [   11.632156] systemd[851]: PAM unable to resolve symbol: pam_sm_open_session
server# [   11.634596] systemd[851]: PAM unable to resolve symbol: pam_sm_close_session
```

I guess, that's the reason fro why `pam_oslogin_admin` does not create the sudoers config file in `/run/google-sudoers.d/mockadmin` to allow `mockadmin` to `sudo`, which is why the test currently is failing.
