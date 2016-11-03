From: "zraexy" <zraexy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qt56.qtwebengine, qt57.qtwebengine: make them build
Date: Thu, 03 Nov 2016 01:52:39 +0000
Message-ID: <20010.c258049220@nixpkgs.nixlore.dev>
In-Reply-To: <20010@nixpkgs.nixlore.dev>
References: <20010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20010#issuecomment-258049220
X-GitHub-Login: zraexy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel It fails on 5.6 because update.py calls update.sh on unix systems and the path it passes to subprocess.call is the path to update.sh relative to the current directory. The problem arises if your current directory is the directory the holds them. In that case the path is just "update.sh" and subprocess.call errors because it expects "./update.sh". 5.7 doesn't error because it only has an update.py. I have no idea why on my system it doesn't error while on hydra it does. I am not sure how one would go about patching this. Should I just override update.py?
