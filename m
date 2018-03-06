From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Replace `assert` with `meta.broken`
Date: Tue, 06 Mar 2018 12:27:38 +0000
Message-ID: <36229.c370765689@nixpkgs.nixlore.dev>
In-Reply-To: <36229@nixpkgs.nixlore.dev>
References: <36229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36229#issuecomment-370765689
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Also, note that some asserts are used as license checks, so can't be treated as "broken" 

Hm. I wonder if creating `lib.licenses.unsatisfied` (like `unfree` only
worse) and setting it when the EULA has not been accepted is a good idea
(asserts are annoying for overrides and for checking `meta`).

Asserts inside `stdenv` are OK, of course (I started in `pkgs` to
exclude `lib` but forgot about `stdenv`).
