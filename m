From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos.tests.printing.*-linux (cups) is failing
Date: Sat, 16 Apr 2016 06:50:39 +0000
Message-ID: <14748.c210748794@nixpkgs.nixlore.dev>
In-Reply-To: <14748@nixpkgs.nixlore.dev>
References: <14748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14748#issuecomment-210748794
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Briefly, what I've found is that the service module used to rely on `systemd.packages = [ cups ]` to make use of upstream units. After splitting, however, you instead end up with a generated service unit containing only directives from nixos, making it an invalid unit, which systemd proceeds to ignore.

EDIT: the test failure persists but now the service runs, verified by interactive vm testing.
