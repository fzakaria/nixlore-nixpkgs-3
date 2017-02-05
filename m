From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postfix service: don't empty local_recipient_maps
Date: Sun, 05 Feb 2017 21:44:13 +0000
Message-ID: <22431.r20179651@nixpkgs.nixlore.dev>
In-Reply-To: <22431@nixpkgs.nixlore.dev>
References: <22431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22431#pullrequestreview-20179651
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

IMHO, it's perfectly okay to merge that change. Most mail servers use virtual aliases for their users anyway, i.e. the host's local name is typically not equal to the domain name, and in that case this change in behavior will not affect people anyway. That's the case on my server, at least.

I don't think we should back-port the change to `release-16.09` though.

I would like see an entry added to `nixos/doc/manual/release-notes/rl-1703.xml`, however, to make sure users updating from one release to the next are aware of this modification.

Reviewed-by: peti <peti@users.noreply.github.com>
