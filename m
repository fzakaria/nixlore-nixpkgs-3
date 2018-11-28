From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-with-extensions: fix insiders build
Date: Wed, 28 Nov 2018 04:30:21 +0000
Message-ID: <49717.c442315929@nixpkgs.nixlore.dev>
In-Reply-To: <49717@nixpkgs.nixlore.dev>
References: <49717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49717#issuecomment-442315929
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to depend on #49716.

@eadwu The "correct" way would be probably to have `passthru = { inherit executableName; }` in your `vscode` derivation so you can query it as `vscode.executableName` from inside `vscode-with-extensions`.
