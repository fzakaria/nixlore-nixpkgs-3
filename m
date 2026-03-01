From: "Abdillah" <Abdillah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate explicit setting of `phases = [...]`
Date: Sun, 01 Mar 2026 06:16:26 +0000
Message-ID: <28910.c3979239323@nixpkgs.nixlore.dev>
In-Reply-To: <28910@nixpkgs.nixlore.dev>
References: <28910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28910#issuecomment-3979239323
X-GitHub-Login: Abdillah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or maybe just document to not forget about fixupPhase?
It is best to resort to documented convention.

Maybe we can provide a way to filter out existing phases, or provide a way to add on top of default phases (append into default). Then document this as best practice as to not forget any important phases.

```
phases = defaults: defaults ++ [ "patchPhase" ];
# or
phases = defaults: filter(phase: ..., defaults);
```
