From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onboard: 1.4.1
Date: Tue, 28 Nov 2017 04:00:53 +0000
Message-ID: <24986.rc153390590@nixpkgs.nixlore.dev>
In-Reply-To: <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
References: <24986@nixpkgs.nixlore.dev> <24986.patch.58b281c3fbd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24986#discussion_r153390590
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/onboard/default.nix b/pkgs/applications/misc/onboard/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +
> +    substituteInPlace  ./Onboard/WordSuggestions.py \
> +    --replace "/usr/bin" "$out/bin"
> +
> +    substituteInPlace  ./setup.py \
> +    --replace "/bin/bash" ${stdenv.shell}
> +    substituteInPlace  ./Onboard/TextDomain.py \
> +    --replace "/bin/bash" "${stdenv.shell}"

Also should be handled by `patchShebangs`.
