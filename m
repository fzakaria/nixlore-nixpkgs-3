From: "progval" <progval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: bootstrap from source
Date: Sun, 19 Apr 2020 10:50:02 +0000
Message-ID: <85542.c616101941@nixpkgs.nixlore.dev>
In-Reply-To: <85542@nixpkgs.nixlore.dev>
References: <85542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85542#issuecomment-616101941
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've attempted this once before but ran into issue building the first "real" rustc with mrustc.

At first I tried being more modular; by replacing most of mrustc's makefiles with nix expressions; but it ended up as a complete mess that didn't even work because multiple .so and .rlib paths were conflicting with each other, causing either missing files, wrong rust version or "possibly newer crate" errors. Was this your issue too?
