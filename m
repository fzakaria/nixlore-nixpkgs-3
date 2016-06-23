From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a module for Emacs daemon
Date: Thu, 23 Jun 2016 09:08:33 +0000
Message-ID: <16356.c227992270@nixpkgs.nixlore.dev>
In-Reply-To: <16356@nixpkgs.nixlore.dev>
References: <16356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16356#issuecomment-227992270
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou I was wondering if the `enabled` option should be split into something like `installed` and `enabled`. The first option would just put the emacs service file in place. The second option would imply the first and make the service `wantedBy = [ "default.target" ]`.

@michalrus I think you have a power user case. In your situation, try directly setting `systemd.user.services.emacs.serviceConfig.ExecStart = pkgs.lib.mkForce "$SHELL --login -c 'emacs --daemon'"`.
