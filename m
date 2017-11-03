From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sourceRoot` requires specifing the base directory?
Date: Fri, 03 Nov 2017 03:17:26 +0000
Message-ID: <31172.c341614462@nixpkgs.nixlore.dev>
In-Reply-To: <31172@nixpkgs.nixlore.dev>
References: <31172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31172#issuecomment-341614462
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dpc The default `sourceRoot` is not empty or `.`, it is the sole directory in the build directory. So when you use `./..` as your `src` and want to remain in the current directory, your `sourceRoot` will contain two parts, `parent-dir/current-dir`.
