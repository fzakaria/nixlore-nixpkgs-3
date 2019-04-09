From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud module: changing config doesn't propagate to the module
Date: Tue, 09 Apr 2019 19:21:09 +0000
Message-ID: <49783.c481399601@nixpkgs.nixlore.dev>
In-Reply-To: <49783@nixpkgs.nixlore.dev>
References: <49783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49783#issuecomment-481399601
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't feel good having stuff in `configuration.nix` that's actually a disguised command line… :/

Something that would sound nicer to me would be an `setup-nextcloud` executable that the user would have to manually run, and a bare-bones `nextcloud` module that does not handle setup or configuration and just makes sure that the systemd unit is setup.

At least the error is obvious (enabling the module without having run the executable would fail), all module options actually mean something, and the impure operation is made explicit.

Either that or, similar to `services.postgresql.initialScript`, rename all the options so it's explicit that they're used only for initial configuration.

Would one of these solutions make sense to you?
