From: "grindhold" <grindhold@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: An easy way to reset any mutable state in a declarative container
Date: Sat, 08 Jul 2023 10:35:58 +0000
Message-ID: <26029.c1627085533@nixpkgs.nixlore.dev>
In-Reply-To: <26029@nixpkgs.nixlore.dev>
References: <26029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26029#issuecomment-1627085533
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i second this. i am developing a project with nixos-containers and often had the case that my dev-database ended up in a weird state. what i did was go to /var/lib/nixos-containers/$container/var/lib/$database and remove everything inside. afterwards i went to the containerdefinition and changed the database's password in order to introduce a state-change that forces a redeployment of the database.
it works fine, but its not pretty indeed.
