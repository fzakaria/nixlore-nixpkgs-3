From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] thanos: init at 0.6.0 & NixOS module
Date: Tue, 30 Apr 2019 16:40:56 +0000
Message-ID: <60500.c488025517@nixpkgs.nixlore.dev>
In-Reply-To: <60500@nixpkgs.nixlore.dev>
References: <60500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60500#issuecomment-488025517
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I see you've done some work on `buildGoModule`. It would be great if you could review commit https://github.com/NixOS/nixpkgs/pull/60500/commits/c93e5ca96a53d79b6c72552105302f271cc19c92. The `thanos` go package needs to have access to the `bzr` executable when downloading the go module dependencies. This commit adds a way to override the `go-modules` derivation so that we can [add `bzr` to the `nativeBuildInputs`](https://github.com/NixOS/nixpkgs/blob/ff7e7e957d79318b17bbb2c5bf5b4df3181a9a7b/pkgs/servers/monitoring/thanos/default.nix#L20:L24).
