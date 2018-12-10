From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apache solr: CVE-2017-12629 & CVE-2017-3163
Date: Mon, 10 Dec 2018 13:55:53 +0000
Message-ID: <33876.c445823124@nixpkgs.nixlore.dev>
In-Reply-To: <33876@nixpkgs.nixlore.dev>
References: <33876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33876#issuecomment-445823124
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im' not familiar with this software but after some research I see that Riak 2.2.0+ search module (named Yokozuna) ships Solr 4.10.4 
See:
https://github.com/NixOS/nixpkgs/blob/b352d47e42b5babe82d937b2d5c77476b663dd88/pkgs/servers/nosql/riak/2.2.0.nix#L4 and https://github.com/basho/yokozuna/blob/develop-2.2/tools/grab-solr.sh#L21

---

* *CVE-2017-12629* : appeared with Solr 5.1 ([source](https://www.exploit-db.com/exploits/43009)) so Riak is not affected ;
* *CVE-2017-3163* : 4.10.x is [concerned but unfixed upstream](https://lists.apache.org/thread.html/a6a33a186f293f9f9aecf3bd39c76252bfc49a79de4321dd2a53b488@%3Csolr-user.lucene.apache.org%3E) because EOS so nothing we can do here ; it's up to Basho to upgrade to Solr 5.5.4+ in Riak KV

---

Closing then?
