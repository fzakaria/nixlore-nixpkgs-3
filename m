From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blueman: 2.0.8 -> 2.1.1
Date: Tue, 03 Sep 2019 01:59:54 +0000
Message-ID: <67731.rc320068334@nixpkgs.nixlore.dev>
In-Reply-To: <67731.patch.e0850f8a94ce@nixpkgs.nixlore.dev>
References: <67731@nixpkgs.nixlore.dev> <67731.patch.e0850f8a94ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67731#discussion_r320068334
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bluetooth/blueman/default.nix b/pkgs/tools/bluetooth/blueman/default.nix
> @@ -1,38 +1,47 @@
> [...]
>    '';
>  
> -  pythonPath = with pythonPackages; [ dbus-python pygobject3 pycairo ];
> +  pythonPath = with pythonPackages; [ pygobject3 pycairo ];
>  
>    propagatedUserEnvPkgs = [ obex_data_server ];
>  
> +  preConfigure = ''

Replace `preConfigure` with just

```nix
configureFlags = [
  "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
  "--with-systemduserunitdir=${placeholder "out"}/lib/systemd/user"
];
```
