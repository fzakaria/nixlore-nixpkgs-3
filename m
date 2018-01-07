From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lighttpd: add Nextcloud sub-service
Date: Sun, 07 Jan 2018 17:32:52 +0000
Message-ID: <19703.c355838499@nixpkgs.nixlore.dev>
In-Reply-To: <19703@nixpkgs.nixlore.dev>
References: <19703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19703#issuecomment-355838499
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two more things I did:
- Nextcloud keeps some state stuff in `config.php`. So I created an immutable `nixos.config.php` which contains configuration specified by the NixOS definition. Then, Nextcloud can mutate `config.php` as it sees fit.
- Add properly wrapped `occ` executable so the user can easily manage the Nextcloud instance. In my `default.nix` it is defined by `occPackage` (though it adds a suffix to the executable name, which was to support multiple Nextcloud installations).
