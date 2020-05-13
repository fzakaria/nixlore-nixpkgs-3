From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skopeo: add wrapper
Date: Wed, 13 May 2020 08:57:33 +0000
Message-ID: <87659.c627849141@nixpkgs.nixlore.dev>
In-Reply-To: <87659@nixpkgs.nixlore.dev>
References: <87659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87659#issuecomment-627849141
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo Would you have an objection if I sent a PR to remove setting the policy at build time?

It's not very clear (and somewhat surprising TBH) that the config in `/etc/containers/policy.json` will be silently ignored unless `skopeo --policy /etc/containers/policy.json` is used.

`skopeo` does throw a fairly clear error if the file doesn't exist and has an `--insecure-policy` option to ignore the error.
