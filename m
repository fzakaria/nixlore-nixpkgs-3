From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: init at 2.32
Date: Tue, 20 Feb 2018 00:49:59 +0000
Message-ID: <34687.rc169196633@nixpkgs.nixlore.dev>
In-Reply-To: <34687.rc169195616@nixpkgs.nixlore.dev>
References: <34687@nixpkgs.nixlore.dev> <34687.rc169195616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34687#discussion_r169196633
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/libinput-gestures/default.nix b/pkgs/tools/inputmethods/libinput-gestures/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      mkdir -p $out
> +      $shell libinput-gestures-setup -d "$out" install
> +      mv "$out/usr/bin" "$out/bin-unwrapped"
> +      mv "$out/usr/share" "$out/share"
> +      rmdir "$out/usr"
> +      mkdir "$out/bin"
> +      substituteInPlace "$out/share/applications/libinput-gestures.desktop" --replace "/usr" "$out"
> +      chmod +x "$out/share/applications/libinput-gestures.desktop"

I agree, but KDE doesn't seem to. If it's not there then running `kioclient5 exec result/share/applications/libinput-gestures.desktop` gives the following confirmation prompt:

![image](https://user-images.githubusercontent.com/649832/36402597-fd73c378-15df-11e8-8d42-ad8f3fa8b301.png)

Clicking Continue fails with the following message:

![image](https://user-images.githubusercontent.com/649832/36402605-1457c6a2-15e0-11e8-9aab-867b53166675.png)

Since /nix/store is read-only. If `libinput-gestures.desktop` is executable then everything works fine.
