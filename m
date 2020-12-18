From: "saulonio" <saulonio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TeXstudio crashes on open file dialog
Date: Fri, 18 Dec 2020 19:02:15 +0000
Message-ID: <79034.c748264633@nixpkgs.nixlore.dev>
In-Reply-To: <79034@nixpkgs.nixlore.dev>
References: <79034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79034#issuecomment-748264633
X-GitHub-Login: saulonio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I don't know if you'll still be getting updates on this issue but I found the same problem in TexStudio 3.0.1 running on Gnome in a different distro (Manjaro). 
What fixed it for me was to force TexStudio to not use the Gnome file dialog. I went to .config/texstudio/texstudio.ini and changed the line  
`Files\Use%20Native%20File%20Dialog=true` to  
`Files\Use%20Native%20File%20Dialog=false`. 
It is a bit unfortunate as I prefer Gnome's dialog over TexStudio's default one, but it did the trick. I haven't had this issue with any other Qt5 apps. I would bet this is a TexStudio bug and not a distro-specific one (but I honestly don't know).
