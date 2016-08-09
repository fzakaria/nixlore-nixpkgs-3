From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: FIX #16837 vagrant plugin install
Date: Tue, 09 Aug 2016 15:27:44 +0000
Message-ID: <17614.c238590116@nixpkgs.nixlore.dev>
In-Reply-To: <17614@nixpkgs.nixlore.dev>
References: <17614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17614#issuecomment-238590116
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of patching this piecemeal, does vagrant work if you just remove the entire `$out/opt/vagrant/embedded/lib/ruby` directory and symlink it to `${ruby}/lib/ruby` instead?

Also, instead of doing this to the files in `$out` after the wrapProgram call, we should make this change earlier in the `installPhase` where we overwrite/symlink other files (i.e. in a temporary directory).
