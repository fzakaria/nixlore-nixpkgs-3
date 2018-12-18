From: "PsyanticY" <PsyanticY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security.pam: make pam_unix.so required, not sufficient
Date: Tue, 18 Dec 2018 16:34:20 +0000
Message-ID: <52488.c448283611@nixpkgs.nixlore.dev>
In-Reply-To: <52488@nixpkgs.nixlore.dev>
References: <52488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52488#issuecomment-448283611
X-GitHub-Login: PsyanticY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli  Not sure of this is the right place to bring this up but when installing `sssd` nixos also keeps `nscd` which is basically doing the same job as sssd. Having 2 caching daemons can cause various issues.
[Here](https://access.redhat.com/documentation/en-us/red_hat_enterprise_linux/7/html/system-level_authentication_guide/usingnscd-sssd) Redhat opinion on this. So what's your opinion on this and how we can address that.
