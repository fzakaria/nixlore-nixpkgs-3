From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix aliases.nix using the wrong self refs.
Date: Tue, 12 Jun 2018 18:09:43 +0000
Message-ID: <41810.c396683214@nixpkgs.nixlore.dev>
In-Reply-To: <41810@nixpkgs.nixlore.dev>
References: <41810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41810#issuecomment-396683214
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mass rebuild seems correct. The difference is that after this PR `xz` and `lzma` (an alias for `xz`) are the same, but before this PR `xz` is built with `bootstrap-stage4-stdenv-linux` and `lzma` with the final `stdenv-linux`.
