From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bundlerApp: take buildInputs
Date: Sat, 25 Aug 2018 15:56:45 +0000
Message-ID: <45435.c415978710@nixpkgs.nixlore.dev>
In-Reply-To: <45435@nixpkgs.nixlore.dev>
References: <45435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45435#issuecomment-415978710
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm It looks like the other `*buildInputs` aren't going to work, because they end up being passed to `buildEnv`, which only takes `buildInputs` and will error on anything else. Should `buildEnv` be updated to take the others as well?
