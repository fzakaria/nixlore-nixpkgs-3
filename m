From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should make-wrapper.sh reset the extraFlagsArray?
Date: Wed, 09 Sep 2015 06:18:37 +0000
Message-ID: <2537.c138798495@nixpkgs.nixlore.dev>
In-Reply-To: <2537@nixpkgs.nixlore.dev>
References: <2537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2537#issuecomment-138798495
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that would lead to unexpected behavior. Perhaps mark the variable local and clear it? (So the same-named variable wouldn't be shadowed when passing through exec.) I don't know bash well enough to be certain.

BTW, I can't find any relevant usage of the variable, so maybe the feature isn't really useful anyway...
