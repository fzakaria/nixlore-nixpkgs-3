From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: missing gschemas
Date: Sat, 18 Mar 2017 17:35:45 +0000
Message-ID: <23474.c287561633@nixpkgs.nixlore.dev>
In-Reply-To: <23474@nixpkgs.nixlore.dev>
References: <23474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23474#issuecomment-287561633
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm working on that now; this will require patches to both GTK and Glib (I also want to patch dconf into GTK so settings for file choosers and other components would work as expected). On the good side this will actually allow us to reduce closure of many applications: most of non-GNOME ones don't actually require `gsettings_desktop_schemas`, just the schemas from GTK 3 itself.

@ttuegel I'm interested, how does Qt find GTK if it's not a build dependency?
