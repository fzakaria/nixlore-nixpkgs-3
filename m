From: "ellis" <ellis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch Qt 5.4.1 to use XDG_CONFIG_DIRS in QSettings
Date: Thu, 25 Aug 2016 05:04:09 +0000
Message-ID: <7525.c242281825@nixpkgs.nixlore.dev>
In-Reply-To: <7525@nixpkgs.nixlore.dev>
References: <7525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7525#issuecomment-242281825
X-GitHub-Login: ellis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@palinek Awesome work!  As a possible negative point, it will break apps that rely on the `F_Application, F_Organization, F_User, F_System` enums -- in practice, I suspect that may actually be a problem.  What would you think of marking the enums as deprecated and initializing the `confFiles` array to have at least 4 elements with reasonable values?
