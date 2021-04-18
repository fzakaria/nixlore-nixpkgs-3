From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS sshd_config and/or PAM(?) breaks this config
Date: Sun, 18 Apr 2021 17:36:05 +0000
Message-ID: <18503.c822029320@nixpkgs.nixlore.dev>
In-Reply-To: <18503@nixpkgs.nixlore.dev>
References: <18503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18503#issuecomment-822029320
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openssh/openssh-portable/blob/master/auth-pam.c and https://github.com/openssh/openssh-portable/blob/master/auth-passwd.c show no immediately visible reasons for options.permit_empty_passwd to fail, and besides, at least in the case of PAM, PAM is the one that delivers the auth failure message anyway, so the auth shouldn't be failing due to SSH anyway, modulo flags it sets.
