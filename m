From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] go_1_11: init at 1.11 and set as default
Date: Sun, 26 Aug 2018 10:46:38 +0000
Message-ID: <45630.c416029535@nixpkgs.nixlore.dev>
In-Reply-To: <45630@nixpkgs.nixlore.dev>
References: <45630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45630#issuecomment-416029535
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adisbladis I discovered this after experimenting with it. The problem is that I wish to shared dependencies between what is loaded by Nix and what can be used by the Go 1.11 compiler when in module mode. That way I'm not downloading the same dependency twice, once during `nix-build`, and another time during `nix-shell` and then using `go build... etc`.

FYI: This sharing of deps between building and development is achieved in the Python Nix.
