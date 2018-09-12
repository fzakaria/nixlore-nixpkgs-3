From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scs: Fix darwin build
Date: Wed, 12 Sep 2018 19:01:22 +0000
Message-ID: <46551.c420761287@nixpkgs.nixlore.dev>
In-Reply-To: <46551@nixpkgs.nixlore.dev>
References: <46551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46551#issuecomment-420761287
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7: Thanks for the pointer. Had a look at the options:
- `LDFLAGS=-Wl,-install_name...` during `buildPhase`
- `install_name_tool -id` during `fixupPhase`
- `fixDarwinDylibNames` in `nativeBuildInputs`

I went for the most convenient, namely `fixDarwinDylibNames`.
