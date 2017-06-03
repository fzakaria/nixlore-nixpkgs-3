From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixup calibre RPATH stuff
Date: Sat, 03 Jun 2017 21:06:41 +0000
Message-ID: <26209.c306001448@nixpkgs.nixlore.dev>
In-Reply-To: <26209@nixpkgs.nixlore.dev>
References: <26209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26209#issuecomment-306001448
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Well, no, your patch does not work. `dontInstall = true;` is strictly equivalent to `installPhase = "";`. The only reason this builds is because it installs nothing. Just check the produced derivation, it is (nearly) empty.

So mine seems the only correct (and hacky) way to go for now.
