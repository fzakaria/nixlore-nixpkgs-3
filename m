From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim update.py: allow different in and out files
Date: Wed, 23 Oct 2019 12:38:48 +0000
Message-ID: <71798.rc338021064@nixpkgs.nixlore.dev>
In-Reply-To: <71798.patch.3820ff9c8be0@nixpkgs.nixlore.dev>
References: <71798@nixpkgs.nixlore.dev> <71798.patch.3820ff9c8be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71798#discussion_r338021064
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/update.py b/pkgs/misc/vim-plugins/update.py
> @@ -330,16 +331,32 @@ def generate_nix(plugins: List[Tuple[str, str, Plugin]]):
> [...]
> +        help="A list of plugins in the form owner/repo"
> +    )
> +    parser.add_argument(
> +        "--out", "-o", dest="outfile", default=DEFAULT_OUT,
> +        help="Filename to save generated nix code"
> +    )
> +
> +    args = parser.parse_args()

Can you put the argument parsing in a function `parse_args()` that return `args` in the end?
