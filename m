From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud update: General error: 1 no such table: oc_appconfig
Date: Tue, 27 Aug 2019 20:29:10 +0000
Message-ID: <67323.c525469826@nixpkgs.nixlore.dev>
In-Reply-To: <67323@nixpkgs.nixlore.dev>
References: <67323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67323#issuecomment-525469826
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a backup of the database somewhere ? (I can't access the online server anymore: Internal Server Error)

AFAIK Nextcloud doesn't do automatic backups, I usually create regular, automated backups with some custom service.

Regarding your current problem: I tested a Nextcloud with `sqlite` in a VM and I didn't encounter any issues (including upgrade stuff). Do you recall the previous Nextcloud version you used (there's **maybe** something broken in their updater).

> I suppose my db was in /var/lib/nextcloud/data/nextcloud.db (I have an owncloud.db next to it :s )

Could you please explain to me why there's an `owncloud.db`? I just checked the Nextcloud code and the file is `<dbname>.db`, so there shouldn't(tm) be an owncloud database.
