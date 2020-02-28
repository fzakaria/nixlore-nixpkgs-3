From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.slackclient: 1.2.1 -> 2.5.0
Date: Fri, 28 Feb 2020 19:48:23 +0000
Message-ID: <80755.rc385889287@nixpkgs.nixlore.dev>
In-Reply-To: <80755.patch.53555e54ef34@nixpkgs.nixlore.dev>
References: <80755@nixpkgs.nixlore.dev> <80755.patch.53555e54ef34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80755#discussion_r385889287
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/errbot/default.nix b/pkgs/applications/networking/errbot/default.nix
> @@ -12,6 +12,28 @@ let
> [...]
> +          sha256 = "073fwf6fm2sqdp5ms3vm1v3ljh0pldi69k048404rp6iy3cfwkp0";
> +        };
> +
> +        propagatedBuildInputs = with self; [ websocket_client requests six ];
> +
> +        checkInputs = with self; [ pytest codecov coverage mock pytestcov pytest-mock responses flake8 ];
> +        # test_server.py fails because it needs connection (I think);
> +        checkPhase = ''

for cherry-picking, I think it would make sense for this to be a separate commit
```
errbot: freeze slackclient at 1.2.1
```
