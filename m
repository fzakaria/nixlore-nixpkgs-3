From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] octave: darwin fix
Date: Mon, 24 Oct 2016 21:22:15 +0000
Message-ID: <19816.c255870030@nixpkgs.nixlore.dev>
In-Reply-To: <19816@nixpkgs.nixlore.dev>
References: <19816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19816#issuecomment-255870030
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the misgivings about putting logic in `all-packages`, but I think it's the way `openblasCompat` is meant to be used (as an override for a package that depends on `openblas`). Likewise for `julia`, really, where the package calls its parameter `openblas`, but `openblasCompat` is swapped in. If you were to `callPackage` `julia` yourself, you'd have to get it right.

I truly don't have strong feelings on this, and I'm fine taking some maintenance responsibility whichever way we go with this PR in case it becomes a question again in the future. I can't merge in any case, so someone else will have to chime in.
