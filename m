From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssh: Consider using Apple's source release on darwin
Date: Wed, 16 Jun 2021 19:34:35 +0000
Message-ID: <62353.c862657787@nixpkgs.nixlore.dev>
In-Reply-To: <62353@nixpkgs.nixlore.dev>
References: <62353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62353#issuecomment-862657787
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xpe It’s a workaround for the fact that the lack of support for `UseKeychain` breaks everything. It’s a way to ensure your `.ssh/config` can be read by Nix OpenSSH while still benefiting from keychain integration when using the system-provided SSH.

Also on the topic of workarounds, I got Mosh to work by overriding it to use a fake `ssh` package that just provides a symlink to the system `ssh` (as Mosh only invokes the binary). This doesn’t help with anything else that uses OpenSSH though.
