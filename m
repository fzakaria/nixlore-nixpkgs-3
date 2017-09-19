From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcstool: init at 0.1.31
Date: Tue, 19 Sep 2017 09:51:40 +0000
Message-ID: <29533.rc139645793@nixpkgs.nixlore.dev>
In-Reply-To: <29533.patch.62a884e0c70e@nixpkgs.nixlore.dev>
References: <29533@nixpkgs.nixlore.dev> <29533.patch.62a884e0c70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29533#discussion_r139645793
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vcstool/default.nix b/pkgs/development/tools/vcstool/default.nix
> @@ -1,21 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0n2zkvy2km9ky9lljf1mq5nqyqi5qqzfy2a6sgkjg2grvsk7abxc";
> +  };
> +
> +  propagatedBuildInputs = [ pyyaml ];
> +
> +  makeWrapperArgs = ["--prefix" "PATH" ":" "${stdenv.lib.makeBinPath [ git bazaar subversion ]}"];

I prefer this over patching, since we have wrappers anyway and it is less like to break in future. I don't know, why I did not work for me in the first place.
