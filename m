From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixpkgs: poor mans doc blocks wip / rfc / etc
Date: Sat, 15 Jul 2017 23:53:17 +0000
Message-ID: <27394.rc127595479@nixpkgs.nixlore.dev>
In-Reply-To: <27394.patch.32928039dc69@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev> <27394.patch.32928039dc69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394#discussion_r127595479
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -1,36 +1,61 @@
> [...]
> +    description = ''
> +      "Right fold" a binary function <literal>op</literal> between
> +      successive elements of <literal>list</literal> with
> +      <literal>nul</literal> as the starting value, i.e.,
> +      <literal>fold op nul [x_1 x_2 ... x_n] == op x_1 (op x_2 ... (op x_n nul))</literal>.
> +      (This is Haskell's <literal>foldr</literal>).
> +
> +      Type: foldr :: (a -> b -> b) -> b -> [a] -> b

type could be his own attribute, it could be re-used for runtime checks as well
