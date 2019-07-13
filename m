From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grafana - Migration failed err: pq: relation \"UQE_user_login\" already exists"
Date: Sat, 13 Jul 2019 11:57:09 +0000
Message-ID: <64281.c511116441@nixpkgs.nixlore.dev>
In-Reply-To: <64281@nixpkgs.nixlore.dev>
References: <64281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64281#issuecomment-511116441
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dR3b Well I hit a bit of a roadblock in automatically provisioning databases for grafana. According to https://community.hortonworks.com/articles/33401/how-to-set-up-grafana-to-use-mysql-database-rather.html with a mysql database the grafana user requires the `with grant option` clause. Currently NixOS can't provision such a user automatically, which is a [known issue](https://github.com/NixOS/nixpkgs/issues/50403).

In the meantime it seems there is a [workaround](https://github.com/grafana/grafana/issues/17771#issuecomment-510407530) for your specific issue.
