From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: add programs.sway.extraOptions
Date: Tue, 24 Dec 2019 22:02:43 +0000
Message-ID: <76437.r336273626@nixpkgs.nixlore.dev>
In-Reply-To: <76437@nixpkgs.nixlore.dev>
References: <76437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76437#pullrequestreview-336273626
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, tbh I'm not sure what do think of this. I guess this is only/mainly relevant when using the session file with a login manager.

It might be better to add an option like `extraOptions` (string or e.g. list of strings) to keep it more generic and add examples for `verbose`, `debug`, `unsupported-gpu` (proprietary AMD), and `my-next-gpu-wont-be-nvidia` ([Nvidia](https://itsfoss.com/wp-content/uploads/2012/09/Linus-Torvalds-Fuck-You-Nvidia.jpg)).

> In fact sway runs on Intel card in such setup, but it detects nvidia drivers alongside and so refuses to start without magic argument

If it does indeed run without proprietary drivers this could qualify for a bug report I guess (maybe one should ask very politely though, especially if the name of a certain company (it who must not be named) is mentioned, which might cause "discomfort" for some readers).
