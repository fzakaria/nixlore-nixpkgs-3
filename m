From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers: deny networkmanager from managing the ve-* and vb-* NICs
Date: Tue, 12 Dec 2017 17:37:33 +0000
Message-ID: <31888.c351126749@nixpkgs.nixlore.dev>
In-Reply-To: <31888@nixpkgs.nixlore.dev>
References: <31888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31888#issuecomment-351126749
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heh, literally the second after merging I realized that the pattern `v[e,b]-*` should be `v[eb]-*`. The latter pattern would also match the unlikely interface name `v,-foo`. I fixed this in 5eb4a8339c7.

@basvandijk Maybe it is fine to leave this in master for a few days until cherry-picking to stable?
