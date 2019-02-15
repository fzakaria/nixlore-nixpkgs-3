From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make kubernetes dns addon more configurable
Date: Fri, 15 Feb 2019 15:23:04 +0000
Message-ID: <55834.c464088484@nixpkgs.nixlore.dev>
In-Reply-To: <55834@nixpkgs.nixlore.dev>
References: <55834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55834#issuecomment-464088484
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@juselius Isn't your usecase an argument for opting out of the kubernetes.dns module completely, i.e. `services.kubernetes.addons.dns.enable = false` and then deploy the dns service manually or add a custom addon to the addon manager with `EnsureExists`? I'd argue that `Reconcile` is the intuitive choice from a declarative point of view.
