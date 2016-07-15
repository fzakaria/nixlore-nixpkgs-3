From: "polendri" <polendri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Terraria server service
Date: Fri, 15 Jul 2016 18:21:20 +0000
Message-ID: <16832.c233028861@nixpkgs.nixlore.dev>
In-Reply-To: <16832@nixpkgs.nixlore.dev>
References: <16832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16832#issuecomment-233028861
X-GitHub-Login: polendri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda: success on both fronts! It's now possible to connect to the session to administrate the server using tmux (as a user in the terraria group). It also now exits by sending "[Enter]exit[Enter]" to the session, which saves the map. The first Enter is to cover the case where the user had previously connected and left a partially-entered a command; while it means we could technically submit a command on the player's behalf if they typed a full command in and didn't it Enter, it seems better to do that than to fail to shut down (or lose map data by killing the server).
