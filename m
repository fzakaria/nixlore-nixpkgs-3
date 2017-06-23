From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Theano cleanup
Date: Fri, 23 Jun 2017 09:03:59 +0000
Message-ID: <26580.c310613154@nixpkgs.nixlore.dev>
In-Reply-To: <26580@nixpkgs.nixlore.dev>
References: <26580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26580#issuecomment-310613154
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is not good yet. When I build `python.pkgs.Theano` it starts downloading the cuda toolkit and such. Looks like the patches are used for each build (with and without cuda), introducing a dependency on cuda regardless. I suppose the second patch is best split in two, with one only used for `TheanoWithCuda`.
