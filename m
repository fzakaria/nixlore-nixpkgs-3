From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos: add the strongswan-swanctl service
Date: Sat, 02 Sep 2017 13:52:53 +0000
Message-ID: <27958.c326745288@nixpkgs.nixlore.dev>
In-Reply-To: <27958@nixpkgs.nixlore.dev>
References: <27958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27958#issuecomment-326745288
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made three small changes to the PR:

* All strongswan and swanctl options now default to `null`. Previously they defaulted to the default specified by strongSwan and if an option was set to the default it would not be rendered in the config file. I think it's better if options set by the user are always rendered in the config file regardless if they're set to the strongSwan default.

* The strongSwan default is documented in the option description.

* In the test I had set `start_action=trap` for `moon`. Thinking about this some more I realized this setting doesn't make sense for `moon` so I removed it. The test appears to be stable.
