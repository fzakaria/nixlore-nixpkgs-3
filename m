From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apache solr: CVE-2017-12629 & CVE-2017-3163
Date: Mon, 10 Dec 2018 14:19:30 +0000
Message-ID: <33876.c445830997@nixpkgs.nixlore.dev>
In-Reply-To: <33876@nixpkgs.nixlore.dev>
References: <33876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33876#issuecomment-445830997
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it is a bit sad but let's close it. Should we mark riak as insecure
then?

On Mon, 10 Dec 2018, 14:55 Renaud, <notifications@github.com> wrote:

> Im' not familiar with this software but after some research I see that
> Riak 2.2.0+ search module (named Yokozuna) ships Solr 4.10.4
> See:
>
> https://github.com/NixOS/nixpkgs/blob/b352d47e42b5babe82d937b2d5c77476b663dd88/pkgs/servers/nosql/riak/2.2.0.nix#L4
> and
> https://github.com/basho/yokozuna/blob/develop-2.2/tools/grab-solr.sh#L21
> ------------------------------
>
>    - *CVE-2017-12629* : appeared with Solr 5.1 (source
>    <https://www.exploit-db.com/exploits/43009>) so Riak is not affected ;
>    - *CVE-2017-3163* : 4.10.x is concerned but unfixed upstream
>    <https://lists.apache.org/thread.html/a6a33a186f293f9f9aecf3bd39c76252bfc49a79de4321dd2a53b488@%3Csolr-user.lucene.apache.org%3E>
>    because EOS so nothing we can do here ; it's up to Basho to upgrade to Solr
>    5.5.4+ in Riak KV
>
> Closing then?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/33876#issuecomment-445823124>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAm_dCOHW5YeHkr7BGIoFd9_v9YU6pPzks5u3mfugaJpZM4Rd005>
> .
>
