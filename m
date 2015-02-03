From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [groovy 2.3.9] cannot build, bad sha256 hash
Date: Tue, 03 Feb 2015 15:28:52 +0000
Message-ID: <5997.c72670008@nixpkgs.nixlore.dev>
In-Reply-To: <5997@nixpkgs.nixlore.dev>
References: <5997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5997#issuecomment-72670008
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have two possible explanations for a bad hash:
- They changed the archive upstream and the hash is just wrong
- The contents of the archive have files/folders differing only in case, and extracting the archive on Mac OS collapses the case, changing the hash of the folder.

I don't think the latter option is likely given that groovy isn't using `fetchzip`.
