From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using `nix-env -i` to install (Python) libraries should generate a warning message.
Date: Fri, 06 Jan 2017 17:52:17 +0000
Message-ID: <19692.c270961577@nixpkgs.nixlore.dev>
In-Reply-To: <19692@nixpkgs.nixlore.dev>
References: <19692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19692#issuecomment-270961577
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a difficult problem. `nix-env -qaP` can list available derivations, and you can add them to a profile with `nix-env` or declaratively. However, `nix-env -qaP` lists only a subset of all *possible* derivations; we can easily create other derivations with the functions we have. Furthermore, adding something to your profile doesn't mean that it provides something that works, as is shown in this thread. 

It's simply impossible to list or install all *possible* derivations, but its at least theoretically possible to list or install only derivations that should be installable; e.g. by flagging them in such a way that Nix recognizes. I don't think Nix provides anything like that yet. An open question remains then - how should users find available (Python) libraries? And how should they find out how to install them?
