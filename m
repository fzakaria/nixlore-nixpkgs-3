From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage fetch-builder.sh fails if package doesn't contain Cargo.lock
Date: Sun, 13 Dec 2015 07:58:49 +0000
Message-ID: <8186.c164236356@nixpkgs.nixlore.dev>
In-Reply-To: <8186@nixpkgs.nixlore.dev>
References: <8186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8186#issuecomment-164236356
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay we've run smack into @unjordy second use case. The idea is we'll have many rust implemented Flow-based Programming C ABI compatible dynamic libs, they will be composed together at runtime to form a graph of components forming an application (or subnet). The FBP virtual machine (fvm) is the executable and it'll dynamically include all of these dependencies. We'd like to get these C ABI components by whatever means, most likely it'll be a Named Data Network. Hence it would be superb if we could write `buildRustPackage` expressions to package up these fbp components. The second instance of this class of error we're experiencing is `capnpc-rust` which is a C ABI library that plugs into `capnp`. This generates a rust src file from https://capnproto.org/language.html files. What needs to be done to get `buildRustPackage` to support packaging rust libraries?
