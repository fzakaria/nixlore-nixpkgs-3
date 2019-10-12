From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mysql: fix mysqlReplication test
Date: Sat, 12 Oct 2019 10:56:57 +0000
Message-ID: <61671.c541313714@nixpkgs.nixlore.dev>
In-Reply-To: <61671@nixpkgs.nixlore.dev>
References: <61671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61671#issuecomment-541313714
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin instead of granting mysql the ability to set resources limits as it likes via `CAP_SYS_RESOURCE`, could we set `LimitNOFILE=` to a sufficiently high value instead? (Maybe via a `mkDefault`), so people can still override it)
