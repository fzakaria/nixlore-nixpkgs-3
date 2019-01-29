From: "Nadrieril" <Nadrieril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix firefox sync-server
Date: Tue, 29 Jan 2019 17:05:53 +0000
Message-ID: <54739.rc251927417@nixpkgs.nixlore.dev>
In-Reply-To: <54739.rc251892791@nixpkgs.nixlore.dev>
References: <54739@nixpkgs.nixlore.dev> <54739.rc251892791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54739#discussion_r251927417
X-GitHub-Login: Nadrieril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/syncserver/default.nix b/pkgs/servers/syncserver/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mozilla-services";
> +    repo = "syncserver";
> +    rev = version;
> +    sha256 = "0hxjns9hz7a8r87iqr1yfvny4vwj1rlhwcf8bh7j6lsf92mkmgy8";
> +  };
> +
> +  buildInputs = with python.pkgs; [ unittest2 ];

It cannot build without `unittest2`, even if `doCkeck` is false, which is why it's in `buildInputs` and not `checkInputs`.
