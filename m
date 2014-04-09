From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Implement standard interface for user services
Date: Wed, 09 Apr 2014 16:47:31 +0000
Message-ID: <2190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2190
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So i have a working implementation for user services using supervisord for managing processes avalible here: https://github.com/kiberpipa/nix-rehash (directory nix-services). It's using the current systemd interface for services to start user services.

I have found a few problems with systemd current interface for services that would be nice to get fixed in the future:
- Dual behaviour that we have for handling service pre and post start scripts if user is root or not. Fact is that the most of the times only data directories have to be created as root and everything else should be handled as normal user. I opened issue for createDataDirs here: https://github.com/NixOS/nixpkgs/issues/2189
- Some commands do not work on osx and this prevents running user services on osx.
- Post start scripts are not allways avalible in process managers, so relying on that kinda breaks functionality.

There's also an option to create different interface for user services, what do you think about that?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2190
