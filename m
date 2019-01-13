From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nicotineplus: init at 1.4.1
Date: Sun, 13 Jan 2019 04:20:52 +0000
Message-ID: <53861.rc247333620@nixpkgs.nixlore.dev>
In-Reply-To: <53861.patch.da9ab66e0a29@nixpkgs.nixlore.dev>
References: <53861@nixpkgs.nixlore.dev> <53861.patch.da9ab66e0a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53861#discussion_r247333620
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/nicotineplus/default.nix b/pkgs/applications/networking/p2p/nicotineplus/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  propagatedBuildInputs = with python2Packages; [ pygobject2 pygtk mutagen ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Python Soulseek Client";
> +    homepage = http://www.nicotine-plus.org/;
> +    downloadPage = https://github.com/Nicotine-Plus/nicotine-plus/releases;
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3Plus;
```
Because of https://github.com/Nicotine-Plus/nicotine-plus/blob/2e8d534c0cf36fe1be5e2f25f89182c870dc4330/setup.py#L16
