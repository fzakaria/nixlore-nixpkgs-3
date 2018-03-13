From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] nixos/zfs: Don't force import by default
Date: Tue, 13 Mar 2018 08:41:04 +0000
Message-ID: <36882.c372587932@nixpkgs.nixlore.dev>
In-Reply-To: <36882@nixpkgs.nixlore.dev>
References: <36882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36882#issuecomment-372587932
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this is not half bad because: Installers from previous NixOS versions will still force import pools, so they continue to work. Now given that proper exporting gets implemented along with this PR everything works out perfectly, because the new installer exports properly *and* doesn't force import (which the installed system also does)

There could however be problems with preexisting zpools and maybe other cases, so I think a period period of 1 release between implementing proper exporting and force importing should be given.
