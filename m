From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc crashes with qgnomeplatform enabled
Date: Fri, 03 Jul 2020 19:25:17 +0000
Message-ID: <87667.c653656738@nixpkgs.nixlore.dev>
In-Reply-To: <87667@nixpkgs.nixlore.dev>
References: <87667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87667#issuecomment-653656738
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Temporarily, we could add wrapGAppsHook and gtk3 to vlc dependencies.

I don't think we should do that anywhere, because it doesn't belong there. It's just that qnomeplatform makes the program need it because it needs to access gtk3. I'm not sure there's any other better way to go than hardcode gtk or have using qgnomeplatform pollute the global environment.
