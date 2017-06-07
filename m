From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conda: init at miniconda 4.3.11
Date: Wed, 07 Jun 2017 11:22:44 +0000
Message-ID: <26443.c306766080@nixpkgs.nixlore.dev>
In-Reply-To: <26443@nixpkgs.nixlore.dev>
References: <26443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26443#issuecomment-306766080
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Indeed, adding all installers inside the same conda shell derivation would cause downloading all the installers to nix store even if only one of them is used inside the conda shell. However, this could be avoided if instead of downloading the miniconda/anaconda installers to store, we would just add simple scripts (e.g., `miniconda3-install`) which fetch the correct installer from the Continuum repo only when called.

So, for instance, `miniconda3-install` would look something like:
```
wget https://repo.continuum.io/miniconda/Miniconda3-${version}-Linux-x86_64.sh -O /tmp/miniconda.sh
chmod +x /tmp/miniconda.sh
bash /tmp/miniconda.sh -b -p ${installationPath}
```
And similarly for `miniconda-install`, `anaconda-install` and `anaconda3-install`. Then we could have all the installers inside one derivation `conda` and the user can use whichever (s)he prefers without the overhead of having multiple big Anaconda installers in nix store. But is this approach bad in some other way?

*EDIT: sha256 hash checking could be added after wget.*
