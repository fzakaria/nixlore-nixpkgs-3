From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell or nix-build in systemd service puts processes in wrong cgroup
Date: Thu, 06 Aug 2020 14:15:32 +0000
Message-ID: <58913.c669954635@nixpkgs.nixlore.dev>
In-Reply-To: <58913@nixpkgs.nixlore.dev>
References: <58913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58913#issuecomment-669954635
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May be the setting https://github.com/NixOS/nixpkgs/blob/ecafef0dd8f35aea4289648988122783b14cf5d4/nixos/modules/security/pam.nix#L442-L445

In nixos this can be set via `security.pam.services.login.setLoginUid = false;` but that seemed to somewhat fix this... not sure of the side effects
