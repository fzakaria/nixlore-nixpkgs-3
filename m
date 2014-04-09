From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Implement `systemd.services.<name>.createDirs`
Date: Wed, 09 Apr 2014 16:46:05 +0000
Message-ID: <2189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2189
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently we don't have interface that would create data directories before service is started. People used to handle this on different ways, that worked more or less successfully:
- Using `user.createHome = true`. That didn't used to work very well, when new interface for users was introduced services used to break.
- Using activation scripts. I like this solution, because it's simple, but it's not used very much.
- Using something i call dual behaviour. So using systemd option `PermissionsStartOnly = true` systemd starts pre and post startup scripts as root. The problem is that you now have to use `su` to become user and then you have to handle dual behaviour if services are started as root (with systemd) or with some other implementation. I especially dislike that behaviour, it also does not work on user services implementation i use (https://github.com/kiberpipa/nix-rehash/tree/master/nix-services) in osx.

Now the question is how should i implement this?
- @shlevy proposed that pre and post start should be split into new service and service would depend on both of them. The problem here is that if we would only need this for creating data dirs, this is kind of overdesign, but on the other hand pre and post scripts could be started independantly.
- Use activation scripts to create directories
- ... ?

I would also need some help implementing this. I think this option is very much needed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2189
