From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qgnomeplatform requires gsettings-desktop-schemas
Date: Mon, 16 Mar 2020 17:51:16 +0000
Message-ID: <81866.c599676558@nixpkgs.nixlore.dev>
In-Reply-To: <81866@nixpkgs.nixlore.dev>
References: <81866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81866#issuecomment-599676558
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst I later isolated the issue with jtojnar on the IRC. Try adding this clause to your configuration and see if you can repro the issue:
```Nix
{
  qt5 = {
    enable = true;
    platformTheme = "gnome";
    style = "adwaita";
  };
}
```
