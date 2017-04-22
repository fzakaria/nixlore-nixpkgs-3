From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Cross lib foundation
Date: Sat, 22 Apr 2017 16:50:35 +0000
Message-ID: <25099.rc112813524@nixpkgs.nixlore.dev>
In-Reply-To: <25099@nixpkgs.nixlore.dev>
References: <25099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25099#discussion_r112813524
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -77,6 +77,38 @@ rec {
> [...]
> +         f_n+1 = rnul;
> +       in
> +         f_0
> +
> +     New in 17.10 --- Until that release is cut, feel free to modify this
> +     function (and update its uses accordingly).
> +  */
> +  dfold = op: lnul: rnul: list:

I’m really not sure this is general enough to be in the base library. The use-cases seem very limited.
