From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grafana - Migration failed err: pq: relation \"UQE_user_login\" already exists"
Date: Fri, 05 Jul 2019 10:22:32 +0000
Message-ID: <64281.c508711660@nixpkgs.nixlore.dev>
In-Reply-To: <64281@nixpkgs.nixlore.dev>
References: <64281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64281#issuecomment-508711660
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test doesn't seem to use a database at all. I'm not familiar with `grafana` so maybe you can answer some questions for me. From a quick search `grafana` seems to work on external data sources, so I'm not clear on why it is generating a database of its own. I assume `grafana` generates its own database to store results of data analysis from the external data source you provided to `grafana`? If so I would suggest both the module and test for `grafana` could benefit from a few minor updates to cover this scenario.

In the meantime it looks like your solution is to downgrade `postgresql` **if** possible. Would that work for now?
