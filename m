From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding a Postgres plugin restarts Postgres
Date: Tue, 14 May 2019 08:47:19 +0000
Message-ID: <61480.c492147335@nixpkgs.nixlore.dev>
In-Reply-To: <61480@nixpkgs.nixlore.dev>
References: <61480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61480#issuecomment-492147335
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can probably disable this behavior for your own use case by setting `systemd.services.postgresql.restartIfChanged = false`. I believe this will apply to any change that would normally restart the service, however.

Example current usage:
https://github.com/NixOS/nixpkgs/blob/3464b50c618931bd8259c830ee2fd734aeab38f9/nixos/modules/services/security/vault.nix#L133
