From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building images doesn't work with Nix 1.12 on NixOS
Date: Thu, 31 Aug 2017 10:53:07 +0000
Message-ID: <28768.c326260761@nixpkgs.nixlore.dev>
In-Reply-To: <28768@nixpkgs.nixlore.dev>
References: <28768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28768#issuecomment-326260761
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure you don't have non-canonical timestamps in the store on your host machine, or during some part of the image generation?

Something like `find /nix/store/ -printf '%T@ %p\n' | grep -v '^1\.0'` tells.
