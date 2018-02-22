From: "sometimes-i-send-pull-requests" <sometimes-i-send-pull-requests@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam-sshagent: only allow managed SSH keys
Date: Thu, 22 Feb 2018 07:46:53 +0000
Message-ID: <32178.c367594394@nixpkgs.nixlore.dev>
In-Reply-To: <32178@nixpkgs.nixlore.dev>
References: <32178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32178#issuecomment-367594394
X-GitHub-Login: sometimes-i-send-pull-requests
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I mentioned in #31611, I currently depend on the behavior as-is, so I would like this to be configurable. I also don't think the configuration being as it is now was an unintentional introduction, since it must have taken some work for @edolstra to come up with https://github.com/NixOS/nixpkgs/commit/3644f9124aaf35f2ad7b17cd05df19226d4e4d1c in the first place, which was necessary for this to work at all. I would be much happier with this patch if:

* It were an controlled by an option
* Whether or not OpenSSH obeys non-managed keys were also an option
* This option controlling `pam_ssh_agent_auth` defaulted to the value of the OpenSSH option

It's probably best if these both default to the more secure option, but it would be good to be consistent. What do you think?
