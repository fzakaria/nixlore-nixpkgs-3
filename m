From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xlock missing after enabling xautolock
Date: Tue, 06 Aug 2019 15:39:28 +0000
Message-ID: <66187.c518725134@nixpkgs.nixlore.dev>
In-Reply-To: <66187@nixpkgs.nixlore.dev>
References: <66187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66187#issuecomment-518725134
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module is not supposed to make `xlock` available in your environment, it merely uses it by default to lock your screen.
If you need `xlock` to be available in your environment you could for example add it declaratively via `environment.systemPackages` or `users.users.<name>.packages`.

Alternatively you could specify `services.xserver.xautolock.nowlocker` and use `xautolock -locknow` in your shell to lock your screen on demand.
