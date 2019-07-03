From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: set secure_path with root-installed software only
Date: Wed, 03 Jul 2019 11:43:04 +0000
Message-ID: <64209.c508058446@nixpkgs.nixlore.dev>
In-Reply-To: <64209@nixpkgs.nixlore.dev>
References: <64209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64209#issuecomment-508058446
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I assume the threat model is:
> A user has some restricted sudo access (eg. only `sudo foo --bar`), and could use $PATH to make `foo` execute arbitrary programs as root if `foo` does a `system()` or similar.

In which case it's AFAIK not nix-specific (anyone could just set $PATH to point to `~/bin`), but the generic attack against sudo, which is as you mention mitigated by `secure_path`.

@alyssais If I'm not mistaken with the above, then I think this is the threat model you were wondering about -- and in this situation `sudo nix-shell` is not a possible bypass :)
