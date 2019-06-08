From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: fixes validation for cross-compilation
Date: Sat, 08 Jun 2019 16:23:22 +0000
Message-ID: <62853.c500137381@nixpkgs.nixlore.dev>
In-Reply-To: <62853@nixpkgs.nixlore.dev>
References: <62853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62853#issuecomment-500137381
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all sorry for the breakage I caused!

In fact @fpletz and I discussed about this in #58718.

> The issue here is that, AFAIUI, cfgc.package will not resolve to the right nativeBuildInput, though I do not understand why exactly.

Same here, we assumed that `nativeBuildInputs` would solve the problem. I'd like to wait for the suggestions of somebody with more experience in cross-compilation first, but I'm happy to help finding an appropriate solution :)

On a side-note: there are some other modules like [`services.prometheus`](https://github.com/NixOS/nixpkgs/blob/70de27bbb4758038e5b87f725d964eefda4898e1/nixos/modules/services/monitoring/prometheus/default.nix#L26-L40) which use a similar approach to validate their configs, I guess they need to be fixed as well.

> This is not as simple as testing with any other sshd, ideally you want to test with the one that will run the configuration

Naively asked: why? In other words: which sort of issues do you have in mind?

The current validation only ensures the syntactical correctness of the resulting sshd configuration, so we shouldn't experience too much behavioral differences in that case, right?
