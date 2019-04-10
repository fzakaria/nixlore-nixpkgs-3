From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cocoapods-beta: init at 1.7.0.beta.3
Date: Wed, 10 Apr 2019 20:28:59 +0000
Message-ID: <59252.c481849581@nixpkgs.nixlore.dev>
In-Reply-To: <59252@nixpkgs.nixlore.dev>
References: <59252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59252#issuecomment-481849581
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just updated this PR 2 with 2 changes:

- Switched to `bundlerApp` so we stop linking our dependencies into the profile, and can get rid of the broken `sandbox-pod` executable.
- Tweaked `bundlerApp` to make the `gemdir` parameter optional just like it is in `bundlerEnv`, as it's unnecessary if we're providing all 3 of `gemfile`, `lockfile`, and `gemset`.
