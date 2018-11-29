From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libselinux: fix cross compilation
Date: Thu, 29 Nov 2018 02:12:52 +0000
Message-ID: <51201.c442679892@nixpkgs.nixlore.dev>
In-Reply-To: <51201@nixpkgs.nixlore.dev>
References: <51201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51201#issuecomment-442679892
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do they need to be `buildInputs`? Perhaps just `nativeBuildInputs` is enough. Did you test the bindings? I suspect the python wrappers around most C libraries are extra likely to be incompatible with cross compilation anyways, because it is not obvious how to combine cross *compilation* with interpreters. If they don't work, you should instead change the default on `enablePython`.
