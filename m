From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runInLinuxVM, test-driver: disable vmx cpu feature for guest vm
Date: Mon, 17 May 2021 00:51:55 +0000
Message-ID: <83920.c841909695@nixpkgs.nixlore.dev>
In-Reply-To: <83920@nixpkgs.nixlore.dev>
References: <83920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83920#issuecomment-841909695
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since https://github.com/NixOS/nixpkgs/pull/95956 is has no sense: `-cpu max` implies `vmx=on`

Also 
https://github.com/NixOS/nixpkgs/blob/2ba3a65a7d54264bf387460e6a2cc0f4a9ea70a7/nixos/tests/virtualbox.nix#L362-L363

is meaningless, `vmx=on` whenever `useKvmNestedVirt` is `true` or `false`
