From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailutils: 2.2 -> 3.2
Date: Tue, 25 Jul 2017 07:23:57 +0000
Message-ID: <27595.c317652963@nixpkgs.nixlore.dev>
In-Reply-To: <27595@nixpkgs.nixlore.dev>
References: <27595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27595#issuecomment-317652963
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests fail with the message `error: root: no such user`. May it be that you don't have `root` in `/etc/passwd`? I have disabled the test if this is the case. (`grep -qo '^root:' /etc/passwd || echo > maidag/tests/mda.at`)
