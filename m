From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Mon, 02 Dec 2019 01:43:31 +0000
Message-ID: <51721.rc352393396@nixpkgs.nixlore.dev>
In-Reply-To: <51721.patch.23e14da330e0@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.patch.23e14da330e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r352393396
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/gawk-with-extensions.nix b/pkgs/tools/text/gawk/gawk-with-extensions.nix
> @@ -0,0 +1,12 @@
> [...]
> +runCommand "gawk-with-extensions" {
> +  buildInputs = [ makeWrapper gawk ] ++ extensions;
> +} ''
> +  mkdir -p $out/bin
> +  for i in ${gawk}/bin/*; do
> +    name="$(basename "$i")"
> +    makeWrapper $i $out/bin/$name \
> +      --suffix AWKLIBPATH : "${gawk}/lib/gawk:''${AWKLIBPATH:-}"

```suggestion
      --prefix AWKLIBPATH : "${gawk}/lib/gawk:''${AWKLIBPATH:-}"
```
