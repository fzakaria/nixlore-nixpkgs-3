From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs coredumps after update
Date: Mon, 27 Feb 2017 04:05:32 +0000
Message-ID: <23160.c282623388@nixpkgs.nixlore.dev>
In-Reply-To: <23160@nixpkgs.nixlore.dev>
References: <23160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23160#issuecomment-282623388
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the reason is some kind of incompatibility between Gtk3 build of emacs and x2go I use to access the server where emacs is installed. The issue has bug reports https://bugzilla.redhat.com/show_bug.cgi?id=1349412 and https://debbugs.gnu.org/cgi/bugreport.cgi?bug=24280 with no solution other than build with Gtk2. I have added this to my config.nix:
```
emacs-gtk2 = lowPrio (appendToName "gtk2" (emacs25.override {
        withGTK2 = true;
        withGTK3 = false;
}));
```

and emacs works again over the x2go connection. I wonder if the snippet should be added to nixpkgs so that there is an easy workaround for others with this problem.
