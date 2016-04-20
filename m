From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross-compilation broken since using multiple outputs
Date: Wed, 20 Apr 2016 15:57:23 +0000
Message-ID: <14817.c212488895@nixpkgs.nixlore.dev>
In-Reply-To: <14817@nixpkgs.nixlore.dev>
References: <14817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14817#issuecomment-212488895
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `buildInputs = [ foo.bin ]`; then the `mkDerivation` will internally try to do `foo.bin.crossDrv`, doesn't it? Of course `bin` isn't a terribly good example, but still...
