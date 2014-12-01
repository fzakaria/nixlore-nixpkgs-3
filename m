From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tested job does not evaluate
Date: Mon, 01 Dec 2014 20:54:39 +0000
Message-ID: <5198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5198
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`tested` job on hydra trunk-combined jobset doesn't evaluate at the moment.

Traceback: https://gist.github.com/6461594418fccbf67bb3
Example patch fixing the issue: https://gist.github.com/07bbd7257a64639efdbd

Looking at the traceback, generating options xml actually evaluates the package option and thus fails for the two packages supported only on 64bit linux.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5198
