From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monit: Allow splitting the config in multiple files
Date: Fri, 18 Sep 2020 23:01:25 +0000
Message-ID: <87553.c695121010@nixpkgs.nixlore.dev>
In-Reply-To: <87553@nixpkgs.nixlore.dev>
References: <87553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87553#issuecomment-695121010
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JoeDupuis I don't understand the point of this. You could already build your configuration over multiple expressions and the NixOS module system would join them into the single /etc/monitrc file. With this, you have go rooting around in a bunch of different nix store paths to see what is going on.

I'm in favor of reverting this.
