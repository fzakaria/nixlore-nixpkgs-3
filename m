From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Activities icons should appear on app install
Date: Tue, 12 May 2020 14:26:47 +0000
Message-ID: <12757.c627379922@nixpkgs.nixlore.dev>
In-Reply-To: <12757@nixpkgs.nixlore.dev>
References: <12757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12757#issuecomment-627379922
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The KDE approach points to a way out: find the function in gnome-shell that gets called when the directory watchers ping it, and call it directly in the reload of the service.
Also, fix the directory watchers so they know about symlinks, or disable them on store paths
