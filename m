From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: no " in mailbox.name
Date: Fri, 09 Feb 2018 12:52:07 +0000
Message-ID: <34759.c364425596@nixpkgs.nixlore.dev>
In-Reply-To: <34759@nixpkgs.nixlore.dev>
References: <34759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34759#issuecomment-364425596
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not faulty. Mailbox names with quotes inside do lead to `doveconf` complaining about errors in the configuration file after and before that commit.
This PR would just make it impossible to specify a mailbox qith quotes in the name. So essentially, right now Dovecot is complaining whereas if this gets merged `nixos-rebuild` will complain about it.
