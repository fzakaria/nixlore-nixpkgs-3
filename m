From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grafana - Migration failed err: pq: relation \"UQE_user_login\" already exists"
Date: Fri, 05 Jul 2019 11:39:16 +0000
Message-ID: <64281.c508731014@nixpkgs.nixlore.dev>
In-Reply-To: <64281@nixpkgs.nixlore.dev>
References: <64281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64281#issuecomment-508731014
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taking a quick look at the module code it doesn't automatically provision a database for the user and leaves that up to them. The test should be expanded to cover at least `mysql` and `postgresql` variants, as well as `sqlite` which is currently covered.

The ownership should be `grafana:grafana` instead of `grafana:nobody` as [`nobody`/`nogroup`](https://github.com/NixOS/nixpkgs/issues/55370) shouldn't be used.
