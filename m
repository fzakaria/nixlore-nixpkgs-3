From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elasticsearch: add 5.x package, service
Date: Tue, 30 May 2017 12:47:40 +0000
Message-ID: <25857.c304867370@nixpkgs.nixlore.dev>
In-Reply-To: <25857@nixpkgs.nixlore.dev>
References: <25857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25857#issuecomment-304867370
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I discovered a workaround for my kibana issue:

* The timeout occurs when kibana tries to add an [index pattern](https://www.elastic.co/guide/en/kibana/current/tutorial-define-index.html). I see my browser (chrome) POSTing some JSON to: `http://kibana.lumi.guide/es_admin/.kibana/index-pattern/mypattern-*'`. For some reason that request times out.

* If I perform the same request via curl (in the chrome network inspector right click on the request and choose Copy->Copy as cURL) it succeeds instantly. After that my index pattern is created and kibana functions correctly.
