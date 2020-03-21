From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: fix service so it works with mysql80 package
Date: Sat, 21 Mar 2020 16:18:00 +0000
Message-ID: <83042.c602067082@nixpkgs.nixlore.dev>
In-Reply-To: <83042@nixpkgs.nixlore.dev>
References: <83042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83042#issuecomment-602067082
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I don't run mysqld service.

With your PR mysql80 test fails with the out of memory kernel panic. This can be fixed by adding `virtualisation.memorySize = 1024;` after `services.mysql.package = pkgs.mysql80;` in the test.
