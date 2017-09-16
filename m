From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Sat, 16 Sep 2017 12:48:12 +0000
Message-ID: <9415.c329966478@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-329966478
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a more difficult problem in there, similarly to NixOS &ndash; various dependencies of libGL.  Unless we want some real black magic, you will only have one version of (say) libc loaded at once in a process &ndash; either ours or the OS one has to win.  Well, libc itself is probably the less risky one in this, but some implementations depend on more fragile libs (we had this libwayland issue).
