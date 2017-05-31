From: "MtP76" <MtP76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plasma 5.8 Task Manager broken
Date: Wed, 31 May 2017 08:15:42 +0000
Message-ID: <26080.c305118880@nixpkgs.nixlore.dev>
In-Reply-To: <26080@nixpkgs.nixlore.dev>
References: <26080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26080#issuecomment-305118880
X-GitHub-Login: MtP76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you fell experimental :-) you could try something what I did:

git clone https://github.com/NixOS/nixpkgs-channels.git
cd nixpkgs-channels
git checkout nixos-17.03
git remote add nixpkgs https://github.com/NixOS/nixpkgs.git
git cherry-pick 2412cec456e48d97462c1046484cb3140f9046a2
nixos-rebuild switch -I nixpkgs=xxxxx/nixpkgs-channels

xxxxx = directory where you run your first command.

Was very smooth for me... but cannot promise anything :-)
