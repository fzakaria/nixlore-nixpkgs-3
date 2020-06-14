From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unity-editor from unity3d cannot find libnss3.so
Date: Sun, 14 Jun 2020 17:42:14 +0000
Message-ID: <86639.c643798447@nixpkgs.nixlore.dev>
In-Reply-To: <86639@nixpkgs.nixlore.dev>
References: <86639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86639#issuecomment-643798447
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand how these lines work:

https://github.com/NixOS/nixpkgs/blob/cdfb8286d93a073fba893a2b187ecfcb89888092/pkgs/development/tools/unity3d/default.nix#L89-L90

The comment says that it excludes "PlaybackEngines", but the actual call to find includes only files with the name "PlaybackEngines". Should the condition be `! -name PlaybackEngines` instead?
