From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs: Fix TRAMP and enable nix-mode
Date: Mon, 21 Oct 2013 22:38:18 +0000
Message-ID: <1094.c26763204@nixpkgs.nixlore.dev>
In-Reply-To: <1094@nixpkgs.nixlore.dev>
References: <1094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1094#issuecomment-26763204
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tramp is bundled with Emacs. Also, the call to eval-after-load will
evaluate the body _after_ tramp has been loaded. It does nothing until
tramp itself is loaded.

I think this is fine to merge. Small change, but useful nonetheless.

On Mon, Oct 21, 2013 at 11:17 PM, Evgeny Egorochkin <
notifications@github.com> wrote:

> If tramp is not installed/enabled, have you tested that this tramp fix
> doesn't
> produce any errors or other troubles?
>
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1094#issuecomment-26757424
> .
