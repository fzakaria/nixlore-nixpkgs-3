From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Nextcloud home directory not automatically created, when specified non-default `home` directory,
Date: Wed, 23 Dec 2026 12:57:15 +0000
Message-ID: <538078.c7993418842@nixpkgs.nixlore.dev>
In-Reply-To: <538078@nixpkgs.nixlore.dev>
References: <538078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538078#issuecomment-7993418842
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RemainAfterExit makes systemd consider the unit active once finished, however a restart should still happen when tmpfiles.d changes: https://github.com/NixOS/nixpkgs/blob/c07e0e3f01bc17f8be24dc6bb4a783472827aa70/nixos/modules/system/boot/systemd/tmpfiles.nix#L269
