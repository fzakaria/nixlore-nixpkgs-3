From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skopeo: add wrapper
Date: Tue, 12 May 2020 15:13:50 +0000
Message-ID: <87659.c627408516@nixpkgs.nixlore.dev>
In-Reply-To: <87659@nixpkgs.nixlore.dev>
References: <87659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87659#issuecomment-627408516
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could actually build a `storage.conf` file with the path of the `fuse-overlay` binary and make this file the default one at build time. 
- the variable we'd need to set: https://github.com/containers/storage/blob/af9373689503bc923c8e1da2ab8ddcdda1e75a62/store.go#L3400)
- and the configuration value to set: https://github.com/containers/storage/blob/master/storage.conf#L74
