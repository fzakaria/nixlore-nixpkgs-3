From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mysql: don't run parts of mysqld.service as root
Date: Tue, 25 Jun 2019 01:45:37 +0000
Message-ID: <61589.c505243776@nixpkgs.nixlore.dev>
In-Reply-To: <61589@nixpkgs.nixlore.dev>
References: <61589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61589#issuecomment-505243776
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>       echo "ALTER USER root@'127.0.0.1' IDENTIFIED WITH unix_socket;"

@thorstenweber83 I wouldn't have thought that to make sense as `mysql`/`mariadb` can only do socket authentication on `localhost`.
