From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome3.gnome-settings-daemon: bypass polkit by using an suid wrapper
Date: Sat, 26 Jan 2019 11:26:50 +0000
Message-ID: <54584.c457823639@nixpkgs.nixlore.dev>
In-Reply-To: <54584@nixpkgs.nixlore.dev>
References: <54584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54584#issuecomment-457823639
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could create the wrapper in a separate derivation like we do with plug-in wrappers (e.g. gimp/wrapper.nix). But that would not really help, as the module is not what is running it, gnome-session is.
