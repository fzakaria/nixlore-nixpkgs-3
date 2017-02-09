From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomboy: init at 1.15.7
Date: Thu, 09 Feb 2017 14:47:00 +0000
Message-ID: <22589.c278662362@nixpkgs.nixlore.dev>
In-Reply-To: <22589@nixpkgs.nixlore.dev>
References: <22589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22589#issuecomment-278662362
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, right. I'm using i3. The problem is that my session's dbus instance can't find the service file of gconf to start it. This would probably be fixed after adding `gnome3.gconf` to `environment.systemPackages` so the service files get linked. After starting `gconfd-2` manually, it works.
