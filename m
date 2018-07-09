From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert removal of `linux_testing_bcachefs` from "linux: remove versions unmaintained upstream"
Date: Mon, 09 Jul 2018 18:51:58 +0000
Message-ID: <43257.c403583042@nixpkgs.nixlore.dev>
In-Reply-To: <43257@nixpkgs.nixlore.dev>
References: <43257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43257#issuecomment-403583042
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- I consider it _good_ to remove unmaintained explicitly versioned kernel branches.  Those explicit attributes are just an artifact of supporting `_latest` on 18.03; I can't see what to improve about this workflow.
- `linux_testing` (at 4.16-rc4) was removed halfway (by me) and that's certainly bad.  For now I made it an alias of `_latest` 5e10df3982d.  I don't expect people will backport -RC bumps to 18.03, but if they do, we can point it to them.
- This MR: on a superficial look it appeared to be some 4.15 kernel, and I assumed those are unmaintained upstream (i.e. possibly vulnerable).
