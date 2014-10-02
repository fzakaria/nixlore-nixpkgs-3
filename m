From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Apple command-line tools
Date: Thu, 02 Oct 2014 04:40:22 +0000
Message-ID: <4365.c57583017@nixpkgs.nixlore.dev>
In-Reply-To: <4365@nixpkgs.nixlore.dev>
References: <4365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4365#issuecomment-57583017
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I think about it, this could be simplified to only have one derivation with two outputs, rather than three derivations. Not sure what is best, and happy to take suggestions!

On the other hand, my two other derivations both use `fixupPhase`, which seems to break on a multi-output derivation like the parent one (I think it assumes `$out`).
