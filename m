From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: No GSettings schemas are installed on the system
Date: Tue, 13 Jun 2017 18:15:16 +0000
Message-ID: <26560.c308202982@nixpkgs.nixlore.dev>
In-Reply-To: <26560@nixpkgs.nixlore.dev>
References: <26560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26560#issuecomment-308202982
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You don't need to rebuild Chromium per se, it should be enough to extend the wrapper with 
```
--prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
--suffix XDG_DATA_DIRS : '${gnome3.defaultIconTheme}/share'
```
