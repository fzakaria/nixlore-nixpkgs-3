From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Top-level nixpkgs-headless package set
Date: Mon, 11 Sep 2017 10:43:16 +0000
Message-ID: <29135.c328492242@nixpkgs.nixlore.dev>
In-Reply-To: <29135@nixpkgs.nixlore.dev>
References: <29135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29135#issuecomment-328492242
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should standardize a parameter name for this, so that we didn't have to keep this in a list that's "far" from the actual package definitions.  (Then you'd simply map over all packages and call `.override` on all that have the name among parameters.)

Anyway, the main thing missing is people defining these "light" variants meaningfully and testing them.  It might still be rather hard to have one "light" to fit all.  (and CI on Hydra, if "we choose" to spend resources on that)
