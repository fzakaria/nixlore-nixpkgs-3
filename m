From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixopsUnstable: don't depend on external URLs
Date: Tue, 21 Nov 2017 11:48:46 +0000
Message-ID: <31869.c346003233@nixpkgs.nixlore.dev>
In-Reply-To: <31869@nixpkgs.nixlore.dev>
References: <31869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31869#issuecomment-346003233
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In Nix 1.12, there is `allow-import-from-derivation` setting flag, I'd assume Hydra sets it to false.

It's because it makes the evaluator build, defeating the purpose of evaluation/build separation and making the whole process happen in one bang on the Hydra master.
