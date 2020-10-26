From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Evaluation error is blocking jobsets
Date: Mon, 26 Oct 2020 13:30:08 +0000
Message-ID: <83647.c716546495@nixpkgs.nixlore.dev>
In-Reply-To: <83647@nixpkgs.nixlore.dev>
References: <83647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83647#issuecomment-716546495
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The eval issue is gone. It turned out to be due to one of the changes I made to the test infrastructure. This has been fixed in https://github.com/NixOS/nixpkgs/pull/101645.

As a result of the joined work on this @samueldr did propose https://github.com/NixOS/hydra/pull/825 which would (hopefully) allow us to spot the source of these errors much quicker. Usually the eval output on hydra is very noisy and any pointer towards where the actual error is coming from is helpful.
