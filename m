From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tridactyl-native: init at 1.14.9
Date: Fri, 24 May 2019 15:56:54 +0000
Message-ID: <61703.rc287421275@nixpkgs.nixlore.dev>
In-Reply-To: <61703.patch.acd171ce4265@nixpkgs.nixlore.dev>
References: <61703@nixpkgs.nixlore.dev> <61703.patch.acd171ce4265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61703#discussion_r287421275
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tridactyl-native/default.nix b/pkgs/tools/networking/tridactyl-native/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  buildPhase = ''
> +    sed -i -e "s|REPLACE_ME_WITH_SED|$out/native_main.py|" "tridactyl.json"
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p "$out/lib/mozilla/native-messaging-hosts"
> +    cp tridactyl.json "$out/lib/mozilla/native-messaging-hosts/"
> +    cp native_main.py "$out/"

You need to wrap this with the correct python interpreter and deps and then installing to $out/bin/tridactyl makes more sense and also prevents potential collisions. Something like
```nix
{ python3Packages }: /* ... */ {
  # ...
  nativeBuildInputs = [ python3Packages.wrapPython ];
  pythonPath = with python3Packages; [ ... ];
  installPhase = ''
    # ...
    cp native_main.py $out/bin/tridactyl
    wrapPythonPrograms
  '';
}
```

should do it. (No idea if it needs any deps at all though, haven't checked).
