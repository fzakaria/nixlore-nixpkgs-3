From: "0x48piraj" <0x48piraj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cef-binary: 151.3.16 -> 158.0.7
Date: Fri, 01 Jan 2027 22:23:59 +0000
Message-ID: <610285.c8292392599@nixpkgs.nixlore.dev>
In-Reply-To: <610285@nixpkgs.nixlore.dev>
References: <610285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610285#issuecomment-8292392599
X-GitHub-Login: 0x48piraj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last commit fixes [`deadlock-mod-manager-cef`](https://github.com/0x48piraj/nixpkgs/blob/e9bc0924bbfc6950d04d3a19cfa825c307dcc374/pkgs/by-name/de/deadlock-mod-manager/package.nix) which this bump would have broken.

Its `cef-dll-sys` build script refuses a CEF newer than its bindings. The commit removes that check the same way graphite and readest do.

Its bundler also copies `libEGL.so` and `libGLESv2.so`. Same reason as #571896 so we drop them.

cc @mistyttm @schromp
