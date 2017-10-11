From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "update-locatedb.service: Failed at step NAMESPACE spawning"
Date: Wed, 11 Oct 2017 10:33:17 +0000
Message-ID: <15083.c335767931@nixpkgs.nixlore.dev>
In-Reply-To: <15083@nixpkgs.nixlore.dev>
References: <15083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15083#issuecomment-335767931
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor found my problem: `update-locatedb.service: Failed at step NAMESPACE spawning /nix/store/rhx6vi4d236w8491i10jdqkdlj9b38cy-unit-script/bin/update-locatedb-start: No such file or directory` does not mean update-locatedb-start can't be found. It means `/var/cache` from the namespace restrictions can't be found, which does not exist on fresh installs. PR trying to fix this at https://github.com/NixOS/nixpkgs/pull/30312
