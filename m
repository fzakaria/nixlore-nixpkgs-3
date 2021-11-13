From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Setup hook to make Exec= paths absolute in desktop files
Date: Sat, 13 Nov 2021 17:52:45 +0000
Message-ID: <68035.c968108182@nixpkgs.nixlore.dev>
In-Reply-To: <68035@nixpkgs.nixlore.dev>
References: <68035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68035#issuecomment-968108182
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We all mentioned there are some programs relying on relative paths since they need copy desktop files.

But it's worth mentioning that there are also some programs relying on absolute paths. KWin expects absolute `Exec=` values to find the desktop file of a running process without security issue, since desktop files may enable some restricted functionalities, see #145777
