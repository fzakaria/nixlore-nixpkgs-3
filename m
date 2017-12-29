From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcvrack: init at 0.5.1
Date: Fri, 29 Dec 2017 04:12:06 +0000
Message-ID: <33132.rc159023744@nixpkgs.nixlore.dev>
In-Reply-To: <33132.patch.7794ef2dba64@nixpkgs.nixlore.dev>
References: <33132@nixpkgs.nixlore.dev> <33132.patch.7794ef2dba64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33132#discussion_r159023744
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vcvrack/default.nix b/pkgs/applications/audio/vcvrack/default.nix
> @@ -0,0 +1,115 @@
> [...]
> +    ln -s ../share/Rack $out/bin/Rack
> +    ln -s ../share/Rack $out/bin/VCVRack
> +
> +    cp -r res     $out/share/
> +    cp -r plugins $out/share/ # todo : only copy libs
> +  '';
> +
> +  meta = {

`stdenv.lib` can be moved to `meta` definition:

```
meta = with stdenv.lib; {
  license = licenses.gpl3;
};
```
