From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make /var/empty immutable (with chattr +i)
Date: Tue, 06 Sep 2016 15:36:28 +0000
Message-ID: <18365.c244991405@nixpkgs.nixlore.dev>
In-Reply-To: <18365@nixpkgs.nixlore.dev>
References: <18365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18365#issuecomment-244991405
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, don't make it a link to the Nix store! Paths in the Nix store can have group = `nixbld`, which will probably cause sshd to fail. Just do `chattr +i /var/empty`.

Also, `/var/empty` is not a GC root, which might cause problems.
