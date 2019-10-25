From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-checkup: init at 0.2.0
Date: Fri, 25 Oct 2019 01:21:31 +0000
Message-ID: <71919.rc338853289@nixpkgs.nixlore.dev>
In-Reply-To: <71919.patch.8ceaf5002867@nixpkgs.nixlore.dev>
References: <71919@nixpkgs.nixlore.dev> <71919.patch.8ceaf5002867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71919#discussion_r338853289
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/extensions/checkup.nix b/pkgs/tools/security/pass/extensions/checkup.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "etu";
> +    repo = "pass-checkup";
> +    rev = version;
> +    sha256 = "17fyf8zj535fg43yddjww1jhxfb3nbdkn622wjxaai2nf46jzh7y";
> +  };
> +
> +  buildInputs = [ coreutils curl findutils gnugrep gnused ];

I don't think this is what you want. 

```
[nix-shell:~/.cache/nix-review/pr-71919]$ nix-store -q --tree ./results/passExtensions.pass-checkup
/nix/store/jikx5y2wb45r1cr0ar0j4ma4f76gh0mq-pass-checkup-0.2.0
+---/nix/store/zavn4np1jvm79f0rafkv0p1mrag09qkz-bash-4.4-p23
    +---/nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27
    |   +---/nix/store/qn76sklvyalzw9ilnxz6sh0020gl2qn6-glibc-2.27 [...]
    +---/nix/store/zavn4np1jvm79f0rafkv0p1mrag09qkz-bash-4.4-p23 [...]
```
curl, grep and other won't be there in your closure by default. 

I'm not sure how pass works, but if this was a standalone script i would do:
```
  postInstall = ''
    wrapProgram $out/lib/password-store/extensions/checkup.bash \
      --set PATH ${ lib.makeBinPath [ coreutils curl findutils gnugrep gnused ] }
  '';
```
