From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [19.03] nix repl errors
Date: Thu, 11 Apr 2019 20:38:37 +0000
Message-ID: <59330.c482302451@nixpkgs.nixlore.dev>
In-Reply-To: <59330@nixpkgs.nixlore.dev>
References: <59330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59330#issuecomment-482302451
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed.

Solution: Remove state.

I had a dead symlink to the rust overlay in my nixpkgs/overlays directory. By filling that symlink, the error got resolved.

BAM!
