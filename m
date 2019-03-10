From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.mysqlclient fails to build
Date: Sun, 10 Mar 2019 20:24:37 +0000
Message-ID: <57263.c471340741@nixpkgs.nixlore.dev>
In-Reply-To: <57263@nixpkgs.nixlore.dev>
References: <57263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57263#issuecomment-471340741
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most likely caused by [enabling `strictDeps`](https://github.com/NixOS/nixpkgs/pull/54182) . Unfortunately, the config-tools are not very configuration friendly.
Until https://github.com/NixOS/nixpkgs/issues/51176 is resolved, I would add `strictDeps = false;` to the package.
