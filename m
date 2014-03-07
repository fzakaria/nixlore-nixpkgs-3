From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: don't clobber the environment of non-login shells
Date: Fri, 07 Mar 2014 14:31:57 +0000
Message-ID: <1656.c37028657@nixpkgs.nixlore.dev>
In-Reply-To: <1656@nixpkgs.nixlore.dev>
References: <1656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1656#issuecomment-37028657
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a quick diagnostic for this bug: enter the command `export PATH=/does/not/exist:$PATH; zsh`. From the child shell, `echo $PATH`. You _should_ see the bad element `/does/not/exist` on your PATH, but on NixOS you will not. This works for any other environment variable too. That's why `nix-shell` doesn't work, nor do non-interactive remote logins through ssh.
