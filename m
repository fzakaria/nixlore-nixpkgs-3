From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several issues in ACME certificates
Date: Sat, 11 Apr 2020 19:56:33 +0000
Message-ID: <84633.c612501828@nixpkgs.nixlore.dev>
In-Reply-To: <84633@nixpkgs.nixlore.dev>
References: <84633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84633#issuecomment-612501828
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just uncovered a new bug in Lego which might be blocking, but it might be a bug for upstream rather: when we change the domains list, it doesn’t regenerate the certificate...

(It might be due to the fact that the script runs `lego renew || lego run` where "run" would be the one to run at that stage)
