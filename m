From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Sat, 16 Sep 2017 12:15:51 +0000
Message-ID: <9415.c329964981@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-329964981
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That could work well enough.  I believe it might do a bit unexpected things when running sub-processes, due to the fact that `LD_LIBRARY_PATH` is just inherited.  Also running non-ELF executables probably won't work with this script, e.g. those produced via `makeWrapper`.
