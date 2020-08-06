From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell or nix-build in systemd service puts processes in wrong cgroup
Date: Thu, 06 Aug 2020 15:57:30 +0000
Message-ID: <58913.c670017049@nixpkgs.nixlore.dev>
In-Reply-To: <58913@nixpkgs.nixlore.dev>
References: <58913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58913#issuecomment-670017049
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can verify that setting `security.pam.services.login.setLoginUid = false;` fixes the issue.
