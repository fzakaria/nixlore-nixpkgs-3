From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-tweak: init at 20.10.0
Date: Fri, 30 Oct 2020 23:27:52 +0000
Message-ID: <85955.c719843152@nixpkgs.nixlore.dev>
In-Reply-To: <85955@nixpkgs.nixlore.dev>
References: <85955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85955#issuecomment-719843152
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mkg20001 I tried on mate in a VM, and on i3wm where I believe I have nothing installed that is related to mate.
> Anyway, I don't see why someone who is not using mate would use mate-tweak.

It's not to cater to people not using mate, it is simply improper packaging as @mkg20001 mentioned. In nixos we don't have FHS `/usr` so gsettings-schemas are not installed globally. If you don't add the packages that have them in `buildInputs` for `wrapGAppsHook` everything will be broken. 

I've actually just investigated why this happens, https://github.com/ubuntu-mate/mate-tweak/blob/f001d41fca81d80a5b9ca27a113696634a16c290/mate-tweak#L992, I'm using plank so I trigger this code. Several other places need this key so we need to add it to buildInputs. I would check if other code is needing a schema that isn't in buildInputs by checking `self.get_string(` in the code.
