From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.myfitnesspal: init at 1.13.3
Date: Sun, 07 Jul 2019 19:33:37 +0000
Message-ID: <64422.rc300881760@nixpkgs.nixlore.dev>
In-Reply-To: <64422.patch.b0fd85501529@nixpkgs.nixlore.dev>
References: <64422@nixpkgs.nixlore.dev> <64422.patch.b0fd85501529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64422#discussion_r300881760
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/myfitnesspal/default.nix b/pkgs/development/python-modules/myfitnesspal/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "4f785341f0499bad8d3400cfcfffd99b7fcf8aac3971390f8ec3dfaed8361b20";
> +  };
> +
> +  # Remove overly restrictive version constraints on keyring and keyrings.alt
> +  postPatch = ''
> +    sed -i 's/keyring>=.*/keyring/' requirements.txt
> +    sed -i 's/keyrings.alt>=.*/keyrings.alt/' requirements.txt
> +  '';

Both modules pass all of their test cases, but I also verified manually that the package works; keyring appears to increment major versions very frequently so I just stripped the version bound entirely rather than loosening it to what we currently have.
