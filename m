From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: error when local url is a string
Date: Wed, 30 Nov 2022 16:37:10 +0000
Message-ID: <17747.c1332440015@nixpkgs.nixlore.dev>
In-Reply-To: <17747@nixpkgs.nixlore.dev>
References: <17747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17747#issuecomment-1332440015
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't something that should ever work. A sandboxed build is not allowed to access arbitrary paths.

If you need to fetch the contents of a directory, reference it as a path.
