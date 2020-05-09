From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VS Code: MS
Date: Sat, 09 May 2020 16:14:06 +0000
Message-ID: <87064.c626199370@nixpkgs.nixlore.dev>
In-Reply-To: <87064@nixpkgs.nixlore.dev>
References: <87064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87064#issuecomment-626199370
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default for vscode, probably not. You can probably port the extension part with patchelf under a derivation under `vscode-extensions`, but the environment variables might take a bit more work. If no bash scripts/executables are called, I'm not sure anything can be done about it, but if there are, you can create a wrapper with `makeWrapper`.
