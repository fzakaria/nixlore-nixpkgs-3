From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Help needed] energyplus: init at 9.0.1
Date: Sat, 19 Jan 2019 11:48:10 +0000
Message-ID: <54307.r194354135@nixpkgs.nixlore.dev>
In-Reply-To: <54307@nixpkgs.nixlore.dev>
References: <54307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54307#pullrequestreview-194354135
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Didn't look into this too extensively but it sounds like the error you have at runtime is because they've checked out shared libraries into their source tree and are reliant on them. Maybe use `autoPatchelfHook` for that or `patchelf` directly.
