From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elasticsearch-2.4.4 Does Not Load
Date: Thu, 09 Feb 2017 07:48:18 +0000
Message-ID: <22565.c278570299@nixpkgs.nixlore.dev>
In-Reply-To: <22565@nixpkgs.nixlore.dev>
References: <22565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22565#issuecomment-278570299
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrewthad I can reproduce your problem if I run elasticsearch manually. The NixOS service is however working fine. It looks like the service sets up ES_HOME with symlinks into the nix store: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/search/elasticsearch.nix#L142

With your changes, does the NixOS service still work correctly?
