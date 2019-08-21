From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide a way to customize the xdg-user-dirs
Date: Wed, 21 Aug 2019 17:43:32 +0000
Message-ID: <33282.c523572259@nixpkgs.nixlore.dev>
In-Reply-To: <33282@nixpkgs.nixlore.dev>
References: <33282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33282#issuecomment-523572259
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is little need for dedicated options, you can just use

```nix
{
  environment.etc."xdg/user-dirs.defaults".text = ''
    DESKTOP=Desktop
    DOCUMENTS=Documents
    DOWNLOAD=Downloads
    MUSIC=Music
    PICTURES=Pictures
    PUBLICSHARE=Public
    TEMPLATES=Templates
    VIDEOS=Videos
  '';
}
```

in your `configuration.nix`.
