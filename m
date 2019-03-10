From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Running heavy tests that want servers in checkPhase
Date: Sun, 10 Mar 2019 14:22:47 +0000
Message-ID: <57250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57250
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently working on packaging Cuckoo Sandbox and making a module for it ( https://github.com/NixOS/nixpkgs/issues/56975 ).
It has an extensive test suite that's run by PyTest during checkPhase, part of which involves accessing some SQL databases, which can be seen being set up in https://github.com/cuckoosandbox/cuckoo/blob/c41c7c5cb09416b7cfc6159811792679e20762f2/.travis.yml

People have suggested to me to try using containers and things such as runc, but I haven't been able to find any existing examples. I'm probably looking for the wrong thing. I presume there might be issues with running in the nix sandbox.

Are there any recommended ways of implementing something like this?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57250
