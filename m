From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warn differently about collisions of identical paths
Date: Tue, 29 May 2018 19:48:09 +0000
Message-ID: <41144.c392919645@nixpkgs.nixlore.dev>
In-Reply-To: <41144@nixpkgs.nixlore.dev>
References: <41144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41144#issuecomment-392919645
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should aim at not having duplicate files. These warnings are needed in order to find them and therefore I'm of the opinion we should not silence them.

In your case (https://discourse.nixos.org/t/collisions-between-identical-files/278), an important question to ask is why you actually get multiple versions of Phonon in your profile. This is due to how we package Qt software; all Qt packages get propagated into the profile.
