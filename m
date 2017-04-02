From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Basename of current directory goes into derivation
Date: Sun, 02 Apr 2017 22:18:36 +0000
Message-ID: <24575.c291019266@nixpkgs.nixlore.dev>
In-Reply-To: <24575@nixpkgs.nixlore.dev>
References: <24575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24575#issuecomment-291019266
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is because the basename of the directory is used in the default unpackPhase here.

That is not related. It's happening on the `src` line in constructs like:
````
stdenv.mkDerivation {
    name = "foo";
    src = ./.;
}
````

... where when copying the `./.` reference to the store the current directory name is used.

Avoiding that needs some new Nix builtin.
