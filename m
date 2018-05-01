From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cifs-utils mount.cifs fails if using kerberos auth
Date: Tue, 01 May 2018 13:46:16 +0000
Message-ID: <34638.c385674188@nixpkgs.nixlore.dev>
In-Reply-To: <34638@nixpkgs.nixlore.dev>
References: <34638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34638#issuecomment-385674188
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's what we do locally and it works, but it feels pretty icky 😄 but then again, the whole idea of the kernel calling back out to userland for this is pretty icky.

It's also not clear to me how such a symlink should work w.r.t. cleanup. If you ever change your configuration, you're going to get a broken symlink into `/run/current-system`. I guess our activation script can make sure the target needs to be there and if not, clean up after itself?
