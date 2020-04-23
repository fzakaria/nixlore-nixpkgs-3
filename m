From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mosh fails to build when installing bash completions
Date: Thu, 23 Apr 2020 22:30:34 +0000
Message-ID: <85893.c618704888@nixpkgs.nixlore.dev>
In-Reply-To: <85893@nixpkgs.nixlore.dev>
References: <85893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85893#issuecomment-618704888
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you meant to link 0d120b1f2514c8f9698edc0a7680a2d4fd77b37c.

Seems to be a regression from #84485 incorrectly dropping `0001-Revert-build-Do-cmake-pc-and-profile-variable-replac.patch` by @FRidh  (added in 061c6b80240e1ff4157e8964154e45c7258cf057).

The "wrong" prefix comes from `${bash-completion}/share/pkgconfig/bash-completion.pc`.

A possible alternative would be to drop the dependency on `bash-completion` for `mosh` (if there's a correct fallback - since we don't actually the prefix from `bash-completion` anyway).
