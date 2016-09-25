From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reorganize gnome package set
Date: Sun, 25 Sep 2016 22:15:01 +0000
Message-ID: <18952.c249450111@nixpkgs.nixlore.dev>
In-Reply-To: <18952@nixpkgs.nixlore.dev>
References: <18952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18952#issuecomment-249450111
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**glib**: I believe this one can be shared and makes little sense to bind to gnome version. I don't remember a glib update causing wider problems anywhere; EDIT: we typically apply it soon after release without waiting for gnome (which takes much more work). EDIT2: the situation seems same also for cairo and pango, for example.

**gtk+**: I suppose you only mean versions >= 3.x, but even there I'm not certain what exactly will happen with the [new stable versioning scheme](https://blog.gtk.org/2016/09/01/versioning-and-long-term-stability-promise-in-gtk/). I assume gnome releases will require those "unstable" 3.9x, perhaps each gnome release with a different "x" (we might alias the latest one as `gtk4`). Most of nixpkgs tree will have to remain on `gtk3` 3.22.y, as I don't expect apps to move so fast, similarly to what was happening with 2->3. If this holds, then 3.9x might belong under gnome and 3.22.y outside, but it might be unnecessary duplication of code.

I know very little about the others, except that NetworkManager is certainly used outside gnome a lot, but that might not be any problem for this at all.
