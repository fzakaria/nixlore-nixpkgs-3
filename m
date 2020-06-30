From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.tinydns: Extend module with typed DNS records
Date: Tue, 30 Jun 2020 02:17:11 +0000
Message-ID: <50891.rc447367713@nixpkgs.nixlore.dev>
In-Reply-To: <50891.r439622440@nixpkgs.nixlore.dev>
References: <50891@nixpkgs.nixlore.dev> <50891.r439622440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50891#discussion_r447367713
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tinydns.nix b/lib/tinydns.nix
> @@ -0,0 +1,125 @@
> [...]
> +                  then parseRecord (f (head l)) (tail l)
> +                  else parseRecord (f "") []
> +             else f;
> +
> +  # Capture the varargs parser and its varargs into a set containing all
> +  # arguments as a list. Run the captured parser on the args when coercing the
> +  # set to string.
> +  captureParser = parser: { args = [];

Why is this indented specially here?
