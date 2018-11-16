From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: add missing system.extraDependencies
Date: Fri, 16 Nov 2018 23:54:11 +0000
Message-ID: <50392.c439563616@nixpkgs.nixlore.dev>
In-Reply-To: <50392@nixpkgs.nixlore.dev>
References: <50392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50392#issuecomment-439563616
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `gtk` as a dependency for the (headless) installer sounds wrong: it'd mean most headless systems would get this dependency.

Have you investigated whether there is a reason for setting `default` to `true`? Would it be possible to have it eg. `mkDefault config.services.xserver.enable;` to have it turned it on by default iff X is turned on?
