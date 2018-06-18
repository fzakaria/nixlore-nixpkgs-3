From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nautilus segfaults with deja-dup installed
Date: Mon, 18 Jun 2018 19:49:12 +0000
Message-ID: <42176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42176
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `deja-dup` is in `environment.systemPackages`, Nautilus does not start because of missing deja-dup GSettings schemas. One possible solution is hard-coding the schema path akin to the [GNOME extensions](https://github.com/NixOS/nixpkgs/pull/36410). Personally, I like this since it will allow us to get rid of the wrappers, but it makes the expressions less clean and maintainable.

The problem also occurs with other plug-ins and extensions or even other GTK applications so we should converge on a solution.

Eventually, we might want to lobby with GLib crowd for less global system state (or at least a single function so the patches could be simpler).

cc @hedning, @tiramiseb, @yegortimoshenko

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42176
