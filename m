From: "roastiek" <roastiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A GNOME Shell extension breaks GNOME Shell
Date: Sun, 29 Oct 2017 13:09:49 +0000
Message-ID: <30022.c340261272@nixpkgs.nixlore.dev>
In-Reply-To: <30022@nixpkgs.nixlore.dev>
References: <30022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30022#issuecomment-340261272
X-GitHub-Login: roastiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have encountered similar behavior as @alexeymuranov. I found in logs that `org.gnome.SettingsDaemon.Datetime.desktop` was segfaulting. I was able to fix my account by running `dconf reset /org/gnome/desktop/datetime/automatic-timezone`. This happens everytime when I try turn on `Automatic Time Zone` in `Date & Time` settings in gnome. So it looks like a different issue.
