From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Thu, 02 Apr 2020 19:58:46 +0000
Message-ID: <82920.c608072435@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-608072435
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed:
* add `interfaceConfig` option
* the `services.jitsi-meet.config` now overrides defaults obtained from the package (as does `interfaceConfig`)

@ArdaXi @betaboon It's pretty ugly (Node.js script with bunch of evals) but it's probably not as bad as using sed:D Please let me know if it works for you.

Regarding authentication I'd prefer to add this in subsequent PR to improve the chance of this one being merged in finite time:) Otherwise I'm not against the module including it.
