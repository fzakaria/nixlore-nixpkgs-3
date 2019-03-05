From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use ${stdenv.shell} instead of /bin/sh where possible
Date: Tue, 05 Mar 2019 20:37:53 +0000
Message-ID: <54094.c469847854@nixpkgs.nixlore.dev>
In-Reply-To: <54094@nixpkgs.nixlore.dev>
References: <54094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54094#issuecomment-469847854
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

substituteInPlace does since it just truncates the same file with `>`. `substituteAll` creates a new file with `>` and therefore should ignore the permissions on the source attribute.
