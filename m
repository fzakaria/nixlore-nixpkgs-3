From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Silently ignored networking.nameservers setting #29202
Date: Fri, 15 Sep 2017 11:18:42 +0000
Message-ID: <29205.r63014190@nixpkgs.nixlore.dev>
In-Reply-To: <29205@nixpkgs.nixlore.dev>
References: <29205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29205#pullrequestreview-63014190
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I actually have a machine that has `nameservers` configured which aren't used because there is a local BIND running, and I do rely on the fact that the local bind overrides the other setting. If we'd merge this PR, then this would break my server's setup. Therefore, I'm 👎 on this PR.

I think it would be okay to add an `assertion` that catches such an arguably inconsistent configuration, but silently changing the behavior of NixOS sounds like a bad idea to me.
