From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea: make use of declarative features where applicable
Date: Mon, 06 Apr 2020 04:07:52 +0000
Message-ID: <61923.c609554043@nixpkgs.nixlore.dev>
In-Reply-To: <61923@nixpkgs.nixlore.dev>
References: <61923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61923#issuecomment-609554043
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please keep in mind `createDatabase` is an option that trades reproducibility for convenience. Since NixOS can't manage the state of a database server (users, tables, databases) you end up with idempotent statements which are merely best efforts to ensure a database is how you described it to be in your `configuration.nix`. If you're relying on this option for reproducibility, not convenience, you're understanding of its intention is incorrect. This is a common problem which demonstrates why options like this are so dangerous.
