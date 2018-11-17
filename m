From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/installer: add missing system.extraDependencies
Date: Sat, 17 Nov 2018 11:00:31 +0000
Message-ID: <50392.c439608210@nixpkgs.nixlore.dev>
In-Reply-To: <50392@nixpkgs.nixlore.dev>
References: <50392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50392#issuecomment-439608210
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I think your commit triggers an infinite loop not detected by nix: my configuration takes more than 1 minute to eval (didn't wait longer) following your commit, and less than 15 seconds before.

I think you can't use `config.` directly in `default`, and that's why I stated `mkDefault`.
