From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Support wrapping a file system under LUKS
Date: Mon, 28 Jan 2019 11:15:57 +0000
Message-ID: <54494.c458090319@nixpkgs.nixlore.dev>
In-Reply-To: <54494@nixpkgs.nixlore.dev>
References: <54494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54494#issuecomment-458090319
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, one thing to note: I'm not 100% sure, but I strongly suspect that having the filesystem with the LUKS header where the passphrase is simply PASSPHRASE will allow accessing the encrypted data even after the passphrase has been changed, simply by using the old header. This is probably worth a mention in the PR.
