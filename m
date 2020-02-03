From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paraview: add wrapQtAppsHook
Date: Mon, 03 Feb 2020 18:22:34 +0000
Message-ID: <79166.r352462652@nixpkgs.nixlore.dev>
In-Reply-To: <79166@nixpkgs.nixlore.dev>
References: <79166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79166#pullrequestreview-352462652
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The actual issue why this isn't wrapped is because it is already in `postInstall`.
What you should do is replace `wrapProgram` with `wrapQtApp`.
And move that to `preFixup`, the phasing is important.
