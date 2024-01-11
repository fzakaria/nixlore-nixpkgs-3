From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup (occ): nextcloud is not installed
Date: Thu, 11 Jan 2024 15:40:34 +0000
Message-ID: <48045.c1887439802@nixpkgs.nixlore.dev>
In-Reply-To: <48045@nixpkgs.nixlore.dev>
References: <48045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48045#issuecomment-1887439802
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess in my case it was because the first time install failed due to bad permission of password files

This got fixed in the meantime: if `nextcloud-setup` cannot read these files (and the occ command would fail subsequently), it fails early.

So the cause for the reopen doesn't exist anymore.

Existing state from previous installs (original problem) must be cleaned up by the administrator, NixOS doesn't touch application state when a service gets removed and reinstalled. If that needs to change, it should be done via a policy for all modules, not by changing a single module to behave slightly differently.

> the current problem is that if you're using a database other than sqlite, the file is created beforehand to store the database identifiers.

That isn't true. Assuming you mean the parameters for a database connection, these are stored in `override.config.php`.
`config.php` is created by `nextcloud-occ`, not by a mechanism from NixOS, so it is actually created by the installation command.

If I'm misunderstanding you, please open a new issue because that is most likely a different issue (even though the symptom might be similar or the same).

I'll close this now because this is about issues that were solved a while ago.
