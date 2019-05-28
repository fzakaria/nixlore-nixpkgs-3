From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Tue, 28 May 2019 13:22:33 +0000
Message-ID: <9415.c496514094@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-496514094
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edahlgren 

> Cool, right. I guess I'm curious, is there still a chance that the drivers nixGL installs can somehow link poorly with applications pinned to specific versions of libstdc++, etc? I guess that'd be true if the drivers can't be compiled from source using the same standard libs and compiler as the application?

I'm not sure I understand your question. The driver that `nixGL` installs link properly with all the needed dependencies (including libc, libstdc++, ...) taken directly from nix. That's the point of `nixGL`. In this case, it will have the same libraries as the application.
