From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tt-rss service: init at 16.3
Date: Sat, 11 Jun 2016 18:40:43 +0000
Message-ID: <16132.c225382553@nixpkgs.nixlore.dev>
In-Reply-To: <16132@nixpkgs.nixlore.dev>
References: <16132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16132#issuecomment-225382553
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda, thank you very much for your review! Looks like I shall pay more attention to the details before commit :)
I updated the PR according to your recomendations, but the only thing I would disagree with is the checking mechanism in `preStart` script.

The difference between the directory containing tt-rss stuff and the database is that the former can be easily restored while the latter don't. The one can naturally assume that deleting the directory won't affect the feeds (as they stored physically in different location), but in reality the next `nixos-rebuild` will wipe this data. And this would be very frustrating. I might be a paranoid a little bit (or just too lazy to make a backup before system update), but I prefer to keep more complex check in order to prevent such a scenario.

Also there is a change in `user` parameter. We can avoid granting `777` to files, but both the service and the web-application should have write access to the directory. I think the simplest way is to run the service and the application under the same account (like `nginx`or `http`). No more extra users and `777`s :)
