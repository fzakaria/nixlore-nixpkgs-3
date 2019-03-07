From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium (72): Add hardware video decoding using VAAPI
Date: Thu, 07 Mar 2019 04:33:27 +0000
Message-ID: <56973.c470381077@nixpkgs.nixlore.dev>
In-Reply-To: <56973@nixpkgs.nixlore.dev>
References: <56973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56973#issuecomment-470381077
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any way to keep the build artifacts and enjoy incremental compilation ?

There has been some thought on that problem .. IIRC @aszlig wants to create `ninja2nix`, which I think is doable, because ninja is pretty regular and has querying capability.

I'm thinking towards including ccache into the compilation (maybe similar to the existing distcc stdenv).

One way or the other (or even another), it's not quite trivial ...
