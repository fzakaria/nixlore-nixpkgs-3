From: "timclassic" <timclassic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: improve reproducibility of layers
Date: Sun, 16 Apr 2017 17:14:43 +0000
Message-ID: <24947.c294362958@nixpkgs.nixlore.dev>
In-Reply-To: <24947@nixpkgs.nixlore.dev>
References: <24947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24947#issuecomment-294362958
X-GitHub-Login: timclassic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I failed to mention that these changes don't affect the ownership of files that originate from outside of the Nix store (e.g files created using the `runAsRoot` attribute).  The modification time is reset on *all* files, however.

I believe this is the desired behavior, as it allows me to create files owned by other users in `runAsRoot` and generally do Docker-y things.
