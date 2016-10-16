From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user is broken
Date: Sun, 16 Oct 2016 23:35:37 +0000
Message-ID: <15653.c254084988@nixpkgs.nixlore.dev>
In-Reply-To: <15653@nixpkgs.nixlore.dev>
References: <15653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15653#issuecomment-254084988
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is your session manager? 

Using slim here.

```
cat --squeeze-blank /etc/pam.d/slim
# Account management.
account sufficient pam_unix.so

# Authentication management.

auth sufficient pam_unix.so nullok likeauth try_first_pass

auth required pam_deny.so

# Password management.
password requisite pam_unix.so nullok sha512

# Session management.
session required pam_env.so envfile=/nix/store/p6hd08lri1yi72jllc35lsdci1a0zdi0-pam-environment

session required pam_unix.so
session required pam_loginuid.so

session optional /nix/store/gslg75qdm4q88rpq1cfpgzhclcx1jipv-systemd-231/lib/security/pam_systemd.so
```
