From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtpass: 1.0.6 -> 1.1.0
Date: Sun, 31 Jan 2016 19:55:50 +0000
Message-ID: <12624.c177597306@nixpkgs.nixlore.dev>
In-Reply-To: <12624@nixpkgs.nixlore.dev>
References: <12624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12624#issuecomment-177597306
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to add `qtsvg` to `buildInputs`, yes, but you also need to wrap the executable with `wrapQtProgram` in the `postInstall` phase. This will ensure that all the required runtime dependencies are present.
