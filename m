From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Tue, 25 Apr 2017 10:47:07 +0000
Message-ID: <25057.c296992454@nixpkgs.nixlore.dev>
In-Reply-To: <25057@nixpkgs.nixlore.dev>
References: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-296992454
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dezgeg,

your fix doesn't seem to change anything, the copying closure call still fails with
[Error 7] Argument list too long

I'm currently checking if I can adjust the copy closure part just as you did adjusted the activationScript

Edit: It seems like I'll have to dig into the python code in nixops/backends/__init__.py and / or nixops/backends/container.py :-(

Edit2: As far as I can tell, https://github.com/NixOS/nixops/blob/master/nixops/backends/__init__.py#L340 is the line where all closures are joined with a space and added to the env var  NIX_SSHOPTS, probably triggering the bash argument list error further down the road.


Kind regards,

Erik
