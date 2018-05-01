From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.9.1 -> 1.10
Date: Tue, 01 May 2018 20:50:48 +0000
Message-ID: <38445.c385786050@nixpkgs.nixlore.dev>
In-Reply-To: <38445@nixpkgs.nixlore.dev>
References: <38445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38445#issuecomment-385786050
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests seem to run indefinitely without success, including the singlenode ones.
In order to make it work I have tried to bump kubernetes to v1.10.2. 

* I spotted an issue with etcd and TLS and therefore bumped etcd to 3.3.4 as it [seemed to have been an upstream issue](https://github.com/coreos/etcd/blob/master/CHANGELOG-3.3.md#security-authentication). The etcd/TLS issue went away, although many other erros remained.
* One log line says that the program *conntrack* is missing

At this point I can't tell if it's a misconfiguration or upstream issues that prevent the setup from working, I'm afraid I have to leave this one to the more experienced, as I don't have that much spare time to debug this.

My changes and the logs of running the dns.singlenode tests are in a gist: https://gist.github.com/steveeJ/8abeb3c02a85aeeb1113969bec84541b
