From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcstool: init at 0.1.31
Date: Tue, 19 Sep 2017 09:51:17 +0000
Message-ID: <29533.rc139645724@nixpkgs.nixlore.dev>
In-Reply-To: <29533.patch.62a884e0c70e@nixpkgs.nixlore.dev>
References: <29533@nixpkgs.nixlore.dev> <29533.patch.62a884e0c70e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29533#discussion_r139645724
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vcstool/default.nix b/pkgs/development/tools/vcstool/default.nix
> @@ -1,21 +1,28 @@
> [...]
> +    sha256 = "0n2zkvy2km9ky9lljf1mq5nqyqi5qqzfy2a6sgkjg2grvsk7abxc";
> +  };
> +
> +  propagatedBuildInputs = [ pyyaml ];
> +
> +  makeWrapperArgs = ["--prefix" "PATH" ":" "${stdenv.lib.makeBinPath [ git bazaar subversion ]}"];
> +
> +  doCheck = false; # requires network

I had to disable the tests again unfortunately.
