From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: prepatch path to cp in 3.2.1
Date: Sun, 25 Aug 2019 18:41:01 +0000
Message-ID: <67457.c524653949@nixpkgs.nixlore.dev>
In-Reply-To: <67457@nixpkgs.nixlore.dev>
References: <67457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67457#issuecomment-524653949
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is similar to this earlier PR:

https://github.com/NixOS/nixpkgs/commit/f08b99c42f02a99ac3fa580d4bd38781bcf7b309#diff-b8f792b209cd32eaaa44079ddebf215d

The only change is that the path to the `copy.go` file has changed.

We need this patch in order to use the `%files` section, as documented here:

* https://sylabs.io/guides/3.0/user-guide/build_a_container.html?highlight=files#section

I also had problems with this non-existing path when starting singularity:

* /var/singularity/mnt/session

I had to create it manually, should this have been created in the `singularity.nix` file somehow?
