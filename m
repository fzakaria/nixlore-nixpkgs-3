From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Clarissa: init at 1.0-80-g00c2581
Date: Tue, 01 Oct 2019 01:09:40 +0000
Message-ID: <69660.rc329846529@nixpkgs.nixlore.dev>
In-Reply-To: <69660.patch.b980b0ff17f2@nixpkgs.nixlore.dev>
References: <69660@nixpkgs.nixlore.dev> <69660.patch.b980b0ff17f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69660#discussion_r329846529
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/clarissa/default.nix b/pkgs/tools/networking/clarissa/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "evils";
> +    repo = "clarissa";
> +    rev = "v${version}";
> +    sha256 = "0xm9v9h4v7s2rdwzfjnmlfas18x9qirrcn01qvclca63pypz3xdk";
> +  };
> +
> +  buildInputs = with pkgs; [ libpcap perl ];

```suggestion
  buildInputs = [ libpcap perl ];
```
