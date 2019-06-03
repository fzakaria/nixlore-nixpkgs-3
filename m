From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] thanos: init at 0.6.0 & NixOS module
Date: Mon, 03 Jun 2019 08:49:55 +0000
Message-ID: <60500.c498169890@nixpkgs.nixlore.dev>
In-Reply-To: <60500@nixpkgs.nixlore.dev>
References: <60500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60500#issuecomment-498169890
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil regarding https://github.com/NixOS/rfcs/pull/42, I understand the motivation for it: NixOS modules that encode every setting as a NixOS option are, to quote the RFC, "time consuming to implement, tedious to review and hard to maintain". This is true. I do think though that the time invested in implementing, reviewing and maintaining the module will benefit the user significantly. She'll get a module which is
* discoverable: every setting is a NixOS options which is searchable and documented
* safe to use: eval-time syntax- and type-checking for every option.

OTOH reducing the time spent implementing, reviewing and maintaining modules is also important so I'm willing to investigate a `config`-based approach. Regarding that I have a few questions:

* Thanos doesn't work with a configuration file but accepts command line arguments instead. It's unclear to me how to map an option of type `types.json` to a list of command line arguments.

  For most type of options the mapping is not that hard. For example we can have:
  `{ store.sd-interval = "10m"; store.unhealthy-timeout = "3m"; }` ->
  `[ ''--store.sd-interval="10m"'' ''store.unhealthy-timeout="3m"'' ]`

  But what to do with repeatable options like:

      --store=<store> ...        Addresses of statically configured store API
                                 servers (repeatable). The scheme may be
                                 prefixed with 'dns+' or 'dnssrv+' to detect
                                 store API servers through respective DNS
                                 lookups.

  This PR solves this by having the option:
  `store.addresses = mkOption { type = types.listOf types.str; ... }`
  This option will then get converted to a list of multiple `--store="<address>"` arguments.

  Of course we could implement the same kind of logic with the `config` setting where we would check if `config` has a `store.addresses` field of type list of string and then converting that. However, in contrast to the NixOS option, that field would not be discoverable.

* Similarly to the above list-based arguments Thanos has key-value-based arguments like:

      --label=<name>="<value>" ...
                                 Labels to be applied to all generated metrics
                                 (repeated). Similar to external labels for
                                 Prometheus, used to identify ruler and its
                                 blocks as unique source.

  How would we specify and convert these? Maybe by checking for a field named `label` in the `config` which should be an attribute set, then converting the name-value pairs to `--label=<name>="<value>"`. This could work but is also not very discoverable.
