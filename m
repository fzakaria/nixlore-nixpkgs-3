From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Sun, 30 Jun 2019 13:27:56 +0000
Message-ID: <60219.c507036449@nixpkgs.nixlore.dev>
In-Reply-To: <60219@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#issuecomment-507036449
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One big problem:

You can't `waitForUnit` on `oneshot` services, as their state goes from `inactive => activating => inactive`. This makes the tests currently fail.

If anybody has an idea on how to test for oneshots firing, please let me know
