From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] holochain-go: init at 0.1.0-alpha
Date: Sat, 07 Jul 2018 14:41:12 +0000
Message-ID: <42937.c403220345@nixpkgs.nixlore.dev>
In-Reply-To: <42937@nixpkgs.nixlore.dev>
References: <42937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42937#issuecomment-403220345
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I recommend vendoring the dependencies using a tool like [godep](https://github.com/tools/godep). This will simplify the nix packaging as the deps.nix doesn't need to be generated anymore, and also allow anyone with go installed to easily run `go get github.com/holochain/holochain-proto` to build their own binary version.

Without locking the dependencies you are going to get github issues about version incompatibilities otherwise.
