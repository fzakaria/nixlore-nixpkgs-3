From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation is misleading w.r.t. `propagatedBuildInputs`
Date: Wed, 20 Dec 2017 07:45:21 +0000
Message-ID: <13686.c352989402@nixpkgs.nixlore.dev>
In-Reply-To: <13686@nixpkgs.nixlore.dev>
References: <13686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13686#issuecomment-352989402
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@berce: python stuff clearly don't consider cross-compiling (yet) &ndash; that's "Native"-or-not part.  Cross-compiling is currently getting rough edges fixed lower in the stack, so I expect making python docs more precise will come later.

For the "propagated"-or-not part, I think it's not inconsistent, only python behaves differently &ndash; IIRC python dependencies aren't normally kept as "string references" to absolute paths somewhere in the outputs, so nix would drop them, and to prevent that, they need to get explicitly propagated.
