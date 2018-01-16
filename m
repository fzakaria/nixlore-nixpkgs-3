From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell Cabal Flags Being Ignored?
Date: Tue, 16 Jan 2018 12:47:26 +0000
Message-ID: <33926.c357949256@nixpkgs.nixlore.dev>
In-Reply-To: <33926@nixpkgs.nixlore.dev>
References: <33926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33926#issuecomment-357949256
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like this is happening because of the preConfigure options for `hmatrix`.

```
       preConfigure = "sed -i hmatrix.cabal -e '/\\/usr\\//D'";   
```
