From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: repackage in an FHS environment
Date: Wed, 13 Jul 2016 14:16:38 +0000
Message-ID: <16752.c232368706@nixpkgs.nixlore.dev>
In-Reply-To: <16752@nixpkgs.nixlore.dev>
References: <16752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16752#issuecomment-232368706
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess I'm late to the party, but I think the main argument for using FHS is that android-studio downloads a bunch of prebuilt programs with /lib/ld-linux.so.2 interpreter. Those won't run (unpatched) on NixOS. It has little to do with read-only Nix store.
