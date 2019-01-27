From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bitwig-studio2: 2.3.5 -> 2.4.3
Date: Sun, 27 Jan 2019 07:45:34 +0000
Message-ID: <53451.c457896634@nixpkgs.nixlore.dev>
In-Reply-To: <53451@nixpkgs.nixlore.dev>
References: <53451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53451#issuecomment-457896634
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah @christoph00 cannot open file dialogs because bitwig is missing the `wrapGAppsHook`, which would add desktop schema files and other modules.
This could look like this: ac8acb283c6380d01e6a9d6722ccebb4cdddaa9c
Also you don't need `glib` and `gnome3.gsettings_desktop_schemas` when you already have gtk in your `buildInputs`.
