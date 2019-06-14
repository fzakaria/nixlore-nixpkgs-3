From: "fritz-k" <fritz-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/physlock: add allowAnyUser option
Date: Fri, 14 Jun 2019 12:58:29 +0000
Message-ID: <34524.c502099522@nixpkgs.nixlore.dev>
In-Reply-To: <34524@nixpkgs.nixlore.dev>
References: <34524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34524#issuecomment-502099522
X-GitHub-Login: fritz-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij If you're still interested in this, the polkit rule
```
/* Allow any user to lock the session/screen */
polkit.addRule(function(action, subject) {
  if (action.id == "org.freedesktop.systemd1.manage-units" &&
      action.lookup("unit") == "physlock.service" &&
      action.lookup("verb") == "start")
    { return polkit.Result.YES; }
});
```
allows every user to run `systemctl start physlock.service`. You could easily add this to the `security.polkit.extraConfig` if `physlock.allowAnyUser` was set.
