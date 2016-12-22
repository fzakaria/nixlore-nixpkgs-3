From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 applications are slow
Date: Thu, 22 Dec 2016 18:10:00 +0000
Message-ID: <21345.c268857189@nixpkgs.nixlore.dev>
In-Reply-To: <21345@nixpkgs.nixlore.dev>
References: <21345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21345#issuecomment-268857189
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar That's exactly my thought, pass through the unwrapped derivation as well as the arguments for the wrapper. 

> Not quite; each additional wrapper adds another level of symlink indirection! 

Why? If I understand correctly what @abbradar wrote and how I see it as well, is that only for the eventual environment (and that consist of multiple packages or a single) you create the symbolic links. 

In `kdeWrapper [(kdeWrapper [a]) (kdeWrapper [b])] = kdeWrapper [a b]` the only derivations built would be the unwrapped, and the eventual env with symbolic links/wrappers, right?
