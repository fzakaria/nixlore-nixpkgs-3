From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/mysql: split database provisioning into a separate systemd unit
Date: Tue, 11 Aug 2020 20:25:34 +0000
Message-ID: <81432.c672261311@nixpkgs.nixlore.dev>
In-Reply-To: <81432@nixpkgs.nixlore.dev>
References: <81432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81432#issuecomment-672261311
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the suggestion of a separate `.service` for each database. I'm thinking a **single** `.service` for all users and then each database init service can run `before` the users init service. Sound good @aszlig?
