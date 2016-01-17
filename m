From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Shell forgets about running Chromium (spawns new instances)
Date: Sun, 17 Jan 2016 15:30:20 +0000
Message-ID: <12433.c172341014@nixpkgs.nixlore.dev>
In-Reply-To: <12433@nixpkgs.nixlore.dev>
References: <12433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12433#issuecomment-172341014
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git bisect on release-15.09 points to commit e905ad130541b4e8b17c649a1c40c8591619ecf6 ("chromium: Updates, fixes #11492"). From that commit and onwards, only new chromium instances will be created in GNOME Shell.

The commit updates Chromium from 45.0.2454.101 to 47.0.2526.73. Nothing in that commit looks suspicious, so I guess Chromium itself broke this :-(
