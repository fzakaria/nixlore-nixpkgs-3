From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: enable rdkafka feature
Date: Mon, 16 Dec 2019 21:09:27 +0000
Message-ID: <75767.r332867435@nixpkgs.nixlore.dev>
In-Reply-To: <75767@nixpkgs.nixlore.dev>
References: <75767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75767#pullrequestreview-332867435
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to reuse the *existing* `rdkafka` package, rather than having the Rust Crate build an entirely separate copy in the background? This will make the build closure smaller and probably improve build times a bit.

When I tried it, it was particularly annoying for some reason, but CMake may handle it better?
