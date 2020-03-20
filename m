From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Fri, 20 Mar 2020 21:54:29 +0000
Message-ID: <76653.c601926465@nixpkgs.nixlore.dev>
In-Reply-To: <76653@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#issuecomment-601926465
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I should have been clearer, but I think we basically worked out that the problem is that the Nix package (if nothing changes in the Hackage update, which I don't really understand) is no longer checking/compiling the builtin/primitive files, because presumably they have moved. This is something we always did, with good reason, and we should make sure we keep doing it.
