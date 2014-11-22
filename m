From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuPG 2.0 and 2.1 incompatibilities
Date: Sat, 22 Nov 2014 06:59:54 +0000
Message-ID: <4888.c64071756@nixpkgs.nixlore.dev>
In-Reply-To: <4888@nixpkgs.nixlore.dev>
References: <4888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4888#issuecomment-64071756
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: Another thing I came across, due to a broken clawsmail pgp, was that the handling of gpg-agent differs from version 2.0 . GnuPG 2.1 do not use GPG_AGENT_INFO anymore. Instead it search for the gpg-agent socket in ~/.gnupg/S.gpg-agent

https://gnupg.org/faq/whats-new-in-2.1.html

`With GnuPG 2.1 the need of GPG_AGENT_INFO has been completely removed and the variable is ignored. Instead a fixed Unix domain socket named S.gpg-agent in the GnuPG home directory (by default ~/.gnupg) is used. The agent is also started on demand by all tools requiring services from the agent.`
