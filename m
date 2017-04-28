From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio-demo: init at 0.14.23
Date: Fri, 28 Apr 2017 12:19:19 +0000
Message-ID: <25265.c297983521@nixpkgs.nixlore.dev>
In-Reply-To: <25265@nixpkgs.nixlore.dev>
References: <25265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25265#issuecomment-297983521
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@layus Run `file /nix/store/*factorio-demo*tar.[gx]z` and see if the contents match the extensions. I can't really offer an explanation for this behavior on the master branch unless you rebased from an older one, since I think the `tar xaf` behavior in stdenv changed to `xz -d | tar x` at some point in recent history. Regardless, the extensions should match the contents of any files written to the store, especially when used as `src` attributes.
