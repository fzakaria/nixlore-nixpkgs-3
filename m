From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: improve usability
Date: Sun, 29 Mar 2020 09:56:30 +0000
Message-ID: <65213.c605611787@nixpkgs.nixlore.dev>
In-Reply-To: <65213@nixpkgs.nixlore.dev>
References: <65213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65213#issuecomment-605611787
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should get rid of propagating build inputs by using `propagatedBuildInputs`. The problem with `propagatedBuildInputs` is that it creates a file, `nix-support/propagated-build-inputs`, with the references causing them to become run-time dependencies, defying the purpose. Now, one could move out the generated binaries, but in my opinion that should not be necessary for small closure size.
