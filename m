From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.cjs: init at 4.4.0
Date: Sat, 18 Jan 2020 13:16:09 +0000
Message-ID: <75680.rc368226506@nixpkgs.nixlore.dev>
In-Reply-To: <75680.patch.fa3d651ee73c@nixpkgs.nixlore.dev>
References: <75680@nixpkgs.nixlore.dev> <75680.patch.fa3d651ee73c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75680#discussion_r368226506
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cjs/spidermonkey_52.nix b/pkgs/desktops/cinnamon/cjs/spidermonkey_52.nix
> @@ -0,0 +1,87 @@
> [...]
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Mozilla's JavaScript engine written in C/C++";
> +    homepage = https://developer.mozilla.org/en/SpiderMonkey;
> +    license = licenses.gpl2; # TODO: MPL/GPL/LGPL tri-license.
> +    maintainers = [ maintainers.abbradar ];
> +    platforms = platforms.linux;

We should still mark it insecure:

```suggestion
    platforms = platforms.linux;
    knownVulnerabilities = [
      "The runtime was extracted from Firefox 52, which EOL’d on September 5, 2018."
    ];
```
