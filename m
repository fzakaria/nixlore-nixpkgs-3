From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curaLulzbot: 15.02.1-1.03-5064 -> 3.6.18
Date: Sat, 13 Jul 2019 14:25:25 +0000
Message-ID: <61054.rc303207234@nixpkgs.nixlore.dev>
In-Reply-To: <61054.patch.784c69adfad9@nixpkgs.nixlore.dev>
References: <61054@nixpkgs.nixlore.dev> <61054.patch.784c69adfad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61054#discussion_r303207234
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uranium/lulzbot.nix b/pkgs/development/python-modules/uranium/lulzbot.nix
> @@ -0,0 +1,46 @@
> [...]
> +  buildInputs = [ python gettext ];
> +  propagatedBuildInputs = [ pyqt5 numpy scipy shapely libarcusLulzbot ];
> +  nativeBuildInputs = [ cmake doxygen ];
> +
> +  patches = [
> +    # Qt 5.12+ support; see https://code.alephobjects.com/rU70b73ba0a270799b9eacf78e400aa8b8ab3fb2ee
> +    (fetchurl {
> +      url = "https://code.alephobjects.com/file/data/bwlg4bwkv4zzqaju4dyi/PHID-FILE-gmlyi636lqqw5ja2il3v/file?diff=1";

This URL no longer works, I get:
```
trying https://code.alephobjects.com/file/data/bwlg4bwkv4zzqaju4dyi/PHID-FILE-gmlyi636lqqw5ja2il3v/file?diff=1
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download file?diff=1 from any mirror
builder for '/nix/store/wyxvmn9rfw6whh81s75pdyw9w5y3f0zd-file?diff=1.drv' failed with exit code 1
```
