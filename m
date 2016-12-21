From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: add services.prometheus.configText option
Date: Wed, 21 Dec 2016 07:32:47 +0000
Message-ID: <21323.c268455922@nixpkgs.nixlore.dev>
In-Reply-To: <21323@nixpkgs.nixlore.dev>
References: <21323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21323#issuecomment-268455922
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an advantage in replacing the full config like you do over the appendConfig style we use in some other nix services?

Mostly, configText was just the first thing that popped into my head. But because of the structured sections in prometheus.yml, I think arbitrary merging makes less sense. Hence we might just as well force replace everything with configText.

On the other hand, I think the wording of the option fits nicely with what you probably want to achieve: provide the _whole_ config and nothing else. With append/extraConfig one may wonder, what does the full config look like? Does NixOS add stuff to the file before append/extraConfig?
