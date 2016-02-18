From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: build wheel in separate function
Date: Thu, 18 Feb 2016 14:41:05 +0000
Message-ID: <12887.c185749799@nixpkgs.nixlore.dev>
In-Reply-To: <12887@nixpkgs.nixlore.dev>
References: <12887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12887#issuecomment-185749799
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A more generic solution would maybe be to enable some compilation cache in these cases. I would really want this and have seen that one can replace stdenv but if that is done a huge rebuild has to be done (last time I tried) https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L5695. If ccache support is enabled in the build script I think that rebuild can be avoided.
