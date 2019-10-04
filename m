From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Fri, 04 Oct 2019 20:18:36 +0000
Message-ID: <65041.c538545771@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-538545771
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... @vladmaraev, Can you try to build with `platforms = with lib.platforms; [ linux darwin];`? If that works, I'll add an assert to ensure that darwin doesn't run with cuda support.

Regarding `pytorchWithCuda`, I'll double-check this and the magma derivation. Currently, I am rebuilding the 17 pytorch-world derivations without the mutation pattern (from https://github.com/NixOS/nixpkgs/pull/65041#discussion_r330674100).

(oops! closed this PR by accident).
