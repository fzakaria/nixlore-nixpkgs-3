From: "aKriJcz" <aKriJcz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: login manager (slim, lightdm) does not start the window manager
Date: Fri, 21 Apr 2017 05:30:09 +0000
Message-ID: <25068.c296073747@nixpkgs.nixlore.dev>
In-Reply-To: <25068@nixpkgs.nixlore.dev>
References: <25068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25068#issuecomment-296073747
X-GitHub-Login: aKriJcz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this. It happened to me just a few minutes ago. Quick fix that helped me is to create a .xsession file in home and put command for xmonad startup there:

    echo xmonad > ~/.xsession
    chmod +x ~/.xsession

## Technical details
- System: NixOS: 17.03.1016.c558d093ab (Gorilla)
- Nix version: 1.11.8
- Nixpkgs version: 17.03.1016.c558d093ab
