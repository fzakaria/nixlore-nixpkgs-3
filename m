From: "kazcw" <kazcw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup not patchelfing all its downloaded binaries
Date: Sat, 29 Sep 2018 15:58:04 +0000
Message-ID: <47374.c425655452@nixpkgs.nixlore.dev>
In-Reply-To: <47374@nixpkgs.nixlore.dev>
References: <47374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47374#issuecomment-425655452
X-GitHub-Login: kazcw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#30941 patched rustup to patchelf its downloads; it's patching everything installed to `.rustup/toolchains/nightly-x86_64-unknown-linux-gnu/bin` to set-interpreter, but not running on the `rustlib` bin directory, and the file in there needs a different patchelf invocation because it links libstdc++.
