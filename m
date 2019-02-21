From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.nix is not building
Date: Thu, 21 Feb 2019 18:32:17 +0000
Message-ID: <56106.c466113139@nixpkgs.nixlore.dev>
In-Reply-To: <56106@nixpkgs.nixlore.dev>
References: <56106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56106#issuecomment-466113139
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libexecinfo` can provide this functionality if needed, FWIW,
but since build system expects it to be part of libc it may
require manually adding `-lexecinfo` to `LDFLAGS` or so.

If it's just for tests, disabling them seems preferrable :).

On Thu, 21 Feb 2019 08:33:48 -0800, Matthew Bauer <notifications@github.com> wrote:
> Actually it looks like it is aws-c-common that is doing this. Maybe we can just disable those tests?
>
> --
> You are receiving this because you were mentioned.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/56106#issuecomment-466068525Non-text part: text/html
