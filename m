From: "fmap" <fmap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell] X11-rm-0.2: A binding to the resource management functions missing from X11.
Date: Sun, 08 Jun 2014 02:47:07 +0000
Message-ID: <2869.c45426890@nixpkgs.nixlore.dev>
In-Reply-To: <2869@nixpkgs.nixlore.dev>
References: <2869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2869#issuecomment-45426890
X-GitHub-Login: fmap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To replicate:
``` bash
% echo 'URxvt*buffered: true' > DB
% cat > Segfault.hs <<EOF
{-# LANGUAGE LambdaCase #-}

import Graphics.X11.XRM (rmGetFileDatabase, rmGetResource)
main :: IO ()
main = rmGetFileDatabase "DB" >>= \case
  Just db -> 
    rmGetResource db "URxvt.buffered" "*"  >>= putStrLn . show
  Nothing ->
    putStrLn "No resources at file-path, man."
EOF
%  ghc Segfault.hs && ./Segfault
```
