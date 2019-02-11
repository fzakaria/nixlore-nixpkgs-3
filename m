From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luarocks: patch sw_vers and gcc
Date: Mon, 11 Feb 2019 20:43:28 +0000
Message-ID: <55580.c462486755@nixpkgs.nixlore.dev>
In-Reply-To: <55580@nixpkgs.nixlore.dev>
References: <55580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55580#issuecomment-462486755
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

/cc @teto The second commit resulted in `PATH=/bin:$PATH`, this caused the chmod error because /bin contains the bsd version that doesn't support --. (Without sandboxing)
