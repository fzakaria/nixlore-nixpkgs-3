From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: Allow paths as submodule values
Date: Sun, 05 Jan 2020 11:29:00 +0000
Message-ID: <76861.c570902655@nixpkgs.nixlore.dev>
In-Reply-To: <76861@nixpkgs.nixlore.dev>
References: <76861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76861#issuecomment-570902655
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Blocked on https://github.com/NixOS/nixpkgs/issues/76977 it seems. The builtin doesn't solve the other problem with path.check, which is adding intermediate cleanSourceWith sources to the store.

> But we then still can't fix either occurrences outside of nixpkgs.

Can be done in the release notes. I don't expect it to be a big problem (famous last words?).
Alternatively we can document the temporary nature of the new parameter and deprecate `submodule`.
