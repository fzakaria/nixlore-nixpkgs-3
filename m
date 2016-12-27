From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature Request: define firefox settings from about:config declaratively
Date: Tue, 27 Dec 2016 11:29:30 +0000
Message-ID: <21244.c269313874@nixpkgs.nixlore.dev>
In-Reply-To: <21244@nixpkgs.nixlore.dev>
References: <21244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21244#issuecomment-269313874
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm not wrong, is not something nix can do, since firefox configuration is per-profile and resides under the user folder.

However, you can achieve it by following this:
http://askubuntu.com/questions/313483/how-do-i-change-firefoxs-aboutconfig-from-a-shell-script
edit 1: the file user.js seems to have been renamed to prefs.js

The file `prefs.js` can be generated from nix with
```
pkgs.writeText "prefs.js" ''
configuration example
''
```

And then linked/copied to the firefox profile dir.

Correct me if I'm wrong
