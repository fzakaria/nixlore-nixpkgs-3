From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam: safe defaults for pam_ssh_agent_auth
Date: Mon, 03 Jun 2019 20:26:50 +0000
Message-ID: <62317.c498413336@nixpkgs.nixlore.dev>
In-Reply-To: <62317@nixpkgs.nixlore.dev>
References: <62317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62317#issuecomment-498413336
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't managed to removed the related entry in`/etc/sduoers` as it's hinted in the manpage of `pam_ssh_agent_auth`, so I removed that commit. I go more in depth about it here: https://github.com/jbeverly/pam_ssh_agent_auth/issues/16.

EDIT: BTW I think that `security.pam.services.<name?>.sshAgentAuth` may be broken (apart from `sudo`) since I don't see how `pam_ssh_agent_auth` can access the user's `SSH_AUTH_SOCK` variable.
