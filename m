From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.firewall.extraCommands: should run before all drop/reject
Date: Mon, 23 Sep 2019 07:00:35 +0000
Message-ID: <69265.c533980784@nixpkgs.nixlore.dev>
In-Reply-To: <69265@nixpkgs.nixlore.dev>
References: <69265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69265#issuecomment-533980784
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just wanted to add this description from the option, as it seems valid to put in here:

Additional shell commands executed as part of the firewall initialisation script. These are executed just before the final "reject" firewall rule is added, so they can be used to allow packets that would otherwise be refused.


Basically when it states `so they can be used to allow packets that would otherwise be refused.`, I would assume it to allow to put things into any table, before drop/reject rules.
