From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dpath: init at 1.4.2
Date: Fri, 05 Oct 2018 01:58:45 +0000
Message-ID: <47887.rc222874892@nixpkgs.nixlore.dev>
In-Reply-To: <47887.patch.09ade5d28135@nixpkgs.nixlore.dev>
References: <47887@nixpkgs.nixlore.dev> <47887.patch.09ade5d28135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47887#discussion_r222874892
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dpath/default.nix b/pkgs/development/python-modules/dpath/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +  version = "1.4.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0gr7816pnzbyh9h1ia0qz0q1f9zfzacwb8dc36js8hw8x14myqqg";
> +  };
> +
> +  meta = {

If you're going to add a new package, it's generally expected that you'll add yourself to the maintainers.

Also, we usually try to write the meta like this:
```
meta = with stdenv.lib; { 
    ... 
}
```
```
