From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fpm package does not depend on rpm
Date: Mon, 02 May 2016 23:27:08 +0000
Message-ID: <15177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15177
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to use `fpm` as packaged in nixpkgs to build myself an RPM and it complained that it was missing the `rpmbuild` binary. For now I can add it to my environment, but I think a better way to handle this sort of thing is to patch the source so that it explicitly depends on the tools it needs, rather than looking for them at runtime in the `PATH`.

I tried to amend the `bundlerEnv` invocation to patch the sources, but `bundlerEnv` doesn't appear to support patching 😕 

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15177
