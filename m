From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra.nixos.org serves broken manifests
Date: Mon, 02 Nov 2015 01:34:18 +0000
Message-ID: <10783.c152886738@nixpkgs.nixlore.dev>
In-Reply-To: <10783@nixpkgs.nixlore.dev>
References: <10783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10783#issuecomment-152886738
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i had similar problems when setting up my own channel, strace revealed that it was pasting the html of a 404 error right into a nix expression, without any escaping, so the strings in the html caused syntax errors
