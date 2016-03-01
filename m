From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for *.dmg archives on OS X
Date: Tue, 01 Mar 2016 15:54:01 +0000
Message-ID: <12969.c190780851@nixpkgs.nixlore.dev>
In-Reply-To: <12969@nixpkgs.nixlore.dev>
References: <12969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12969#issuecomment-190780851
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpscholten Some dmg files are compressed with bzip2 or xz. The dmg tool will just spit out garbage if you give it a compressed dmg. File can usually detect which compression it is, then you need to unzip it like a single file before giving it to dmg.
