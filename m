From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel is not supported on darwin
Date: Mon, 21 Nov 2016 14:05:50 +0000
Message-ID: <20579.c261946825@nixpkgs.nixlore.dev>
In-Reply-To: <20579@nixpkgs.nixlore.dev>
References: <20579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20579#issuecomment-261946825
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's not very friendly to depend on `buildFHSUserEnv` ☹️  I'm guessing someone will need to think through how to make that work without it, probably with some judicious use of `patchelf` (on Linux) and `install_name_tool` (on Darwin) to rewrite the bootstrap binaries to point to sensible places in the store.
