From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building mesa 12.0
Date: Tue, 02 Aug 2016 15:48:23 +0000
Message-ID: <17442.c236947667@nixpkgs.nixlore.dev>
In-Reply-To: <17442@nixpkgs.nixlore.dev>
References: <17442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17442#issuecomment-236947667
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pythonPath` is used when creating wrappers for binaries. Since you don't produce any scripts that depend on Python modules that is irrelevant.

The solution I referred to first is to export `PYTHONPATH` in say the `configurePhase`. If `PYTHONPATH` then contains the path to `Mako` then when `python` is invoked, it will find `Mako`.
