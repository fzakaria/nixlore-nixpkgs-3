From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UIDs are not assigned for all service module users
Date: Thu, 02 May 2019 15:44:01 +0000
Message-ID: <60732.c488724700@nixpkgs.nixlore.dev>
In-Reply-To: <60732@nixpkgs.nixlore.dev>
References: <60732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-488724700
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has nothing specific to do with gitea or matterbridge, this is a generic problem with automatic assignment of UIDs over multiple NixOS generations. The long-term fix is to determine which modules have users without UID assignments and either remove their need for a user, or assign the user a uid. An alternative solution could be to augment the automatic uid assignment system to not reuse IDs.
