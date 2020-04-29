From: "toschmidt" <toschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mailspring: init at 1.7.8
Date: Wed, 29 Apr 2020 09:48:00 +0000
Message-ID: <85492.rc417193802@nixpkgs.nixlore.dev>
In-Reply-To: <85492.rc416952483@nixpkgs.nixlore.dev>
References: <85492@nixpkgs.nixlore.dev> <85492.rc416952483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85492#discussion_r417193802
X-GitHub-Login: toschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mailspring/default.nix b/pkgs/applications/networking/mailreaders/mailspring/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  runtimeDependencies = [
> +    openssl
> +    coreutils
> +    udev.lib
> +  ];
> +
> +  unpackPhase = /* sh */ ''
> +    dpkg -x $src .

Yes, mailspring depends on a private repo, that implements syncing mails. I found no other way to get the binary than depackaging one of the provided builds.
