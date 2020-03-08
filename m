From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] appimage-run: unify appimageTools and appimage-run
Date: Sun, 08 Mar 2020 15:31:49 +0000
Message-ID: <81833.c596217909@nixpkgs.nixlore.dev>
In-Reply-To: <81833@nixpkgs.nixlore.dev>
References: <81833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81833#issuecomment-596217909
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timokau  : could it be you missed add "$@" to https://github.com/NixOS/nixpkgs/commit/19e075b53b8283b25dbf60d47f1d6bf35f88ccb4#diff-ae84e7b07459c504b804db2a1f54636dR51 ?
 and that @tilpner  count on exec to not wrapping the next exec in an else case ? I'd like provide a better way to override the exec argument, perhaps letting people provide rarun2 options on cmd options and add some option in wrapAppImage() to override the runScript ?
