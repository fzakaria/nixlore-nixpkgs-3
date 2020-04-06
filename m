From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Pantheon use mutter334
Date: Mon, 06 Apr 2020 06:55:05 +0000
Message-ID: <73906.c609600233@nixpkgs.nixlore.dev>
In-Reply-To: <73906@nixpkgs.nixlore.dev>
References: <73906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73906#issuecomment-609600233
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found some bugs with do not disturb not working with the new notification server:
https://github.com/elementary/switchboard-plug-notifications/pull/66
https://github.com/elementary/wingpanel-indicator-notifications/pull/110 (merged)

They were using `lookup` from `SettingsSchemaSource get_default`, but without `recursive` being true.
Reading the docs that is going to always be a problem on NixOS:
> The returned source may actually consist of multiple schema sources from different directories, depending on which directories were given in `XDG_DATA_DIRS` and `GSETTINGS_SCHEMA_DIR`. For this reason, all lookups performed against the default source should probably be done recursively.
