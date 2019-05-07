From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vokoscreen-beta: init at 2.5.8
Date: Tue, 07 May 2019 14:51:28 +0000
Message-ID: <61053.c490113530@nixpkgs.nixlore.dev>
In-Reply-To: <61053@nixpkgs.nixlore.dev>
References: <61053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61053#issuecomment-490113530
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A beta package increases the maintenance costs, especially keeping the two expressions in sync.

Is there any reason why someone would need the old version (e.g. removed functionality)? In practice, we often see that while a release was not yet labelled stable, it is actually more stable than the most recent stable build, thanks to newly added bug fixes. For that reason, many packages in nixpkgs often use “unstable” releases or even VCS snapshots.

But really, it needs to be judged on case by case basis. If the beta introduces more bugs than it fixes then parallel expression would be justified. In that case both expressions should share a directory and perhaps inherit from single common expression.
