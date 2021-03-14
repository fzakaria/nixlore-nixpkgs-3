From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System-wide gsettings override do not work in gnome3
Date: Sun, 14 Mar 2021 15:12:47 +0000
Message-ID: <66554.c798924386@nixpkgs.nixlore.dev>
In-Reply-To: <66554@nixpkgs.nixlore.dev>
References: <66554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66554#issuecomment-798924386
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing changed from above. Since the option can only change the defaults, you need to clear the current value of the setting from the configuration database using `dconf reset /org/gnome/desktop/background/picture-uri` for the default to be used.

For a proper configuration, we need #54150.
