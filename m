From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] riot-{web,desktop}: 1.5.10 -> 1.5.12
Date: Fri, 06 Mar 2020 22:25:47 +0000
Message-ID: <81849.c595991078@nixpkgs.nixlore.dev>
In-Reply-To: <81849@nixpkgs.nixlore.dev>
References: <81849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81849#issuecomment-595991078
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backported as b780aefc621d0cd6131c68907ec0c9fb28e65650, 44d322f4888ae45c5b1da545e48a26cbdc912599.

@pacien I found one problem though: it's not possible anymore to set `default_hs_url` and `default_server_config` at the same time (riot refuses to work in that case).
I stumbled upon this issue as I have a `default_hs_url` in my config which worked perfectly fine with riot-web 1.5.10. A workaround is to set `default_server_config` to `null` (it's only used to set matrix.org as default hs atm). Do you think it's a good idea to unset `default_server_config` from `config.sample.json` by default?
