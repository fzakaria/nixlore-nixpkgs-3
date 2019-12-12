From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.numpy: consistent mklSupport attribute
Date: Thu, 12 Dec 2019 07:10:38 +0000
Message-ID: <74894.c564880345@nixpkgs.nixlore.dev>
In-Reply-To: <74894@nixpkgs.nixlore.dev>
References: <74894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74894#issuecomment-564880345
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If another blas implementation were to pop up, I'd probably prefer renaming this field everywhere to blasProvider and switching on it. 

Right. And should the value be a package, or a string? If its a package, how do we know which blas it is? Right now we know because of the `passthru` attribute that sets it. Therefore, there's no need for a special attribute.
