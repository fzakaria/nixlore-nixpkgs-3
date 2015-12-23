From: "Nekroze" <Nekroze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuPG 2 compatability issue
Date: Wed, 23 Dec 2015 23:16:21 +0000
Message-ID: <11912.c167007246@nixpkgs.nixlore.dev>
In-Reply-To: <11912@nixpkgs.nixlore.dev>
References: <11912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11912#issuecomment-167007246
X-GitHub-Login: Nekroze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Its ok, I'm not always as clear as I wish I was.

@copumpkin I am still new to the Nix language and have had little time to learn it so I am not sure what the fix is.

For clarity through, the `gpg2` package contains a binary `gpgkey2ssh` and that binary is looking for a binary called `gpg` which is available in the `gnupg1compat` package. It seems like we should not have a binary in a package that requires a different package to use it, so I assumed this was a mistake/issue.
