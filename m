From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impurity causing initrd failing to build (due to filesystem/ext4)
Date: Fri, 20 May 2016 20:37:18 +0000
Message-ID: <15581.c220712472@nixpkgs.nixlore.dev>
In-Reply-To: <15581@nixpkgs.nixlore.dev>
References: <15581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15581#issuecomment-220712472
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I think that is indirectly caused by Nix not doing enough fsync() calls. That is, it's not an ext4 bug but rather working as expected (from their point of view).
