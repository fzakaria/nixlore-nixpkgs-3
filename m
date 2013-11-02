From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager package: Error launching. "Missing or misconfigured D-Bus session bus daemon"
Date: Sat, 02 Nov 2013 14:49:06 +0000
Message-ID: <1119.c27623397@nixpkgs.nixlore.dev>
In-Reply-To: <1119@nixpkgs.nixlore.dev>
References: <1119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1119#issuecomment-27623397
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes and no.

All dependencies that doesn't cause _system-wide side effects_ will be brought in. Nix is a multi-user package system and it wouldn't be safe if any user could install a package that changed the state of the overall system (like starting a service listening on a privileged port). Users can only install packages that affect themselves and not anyone else. System-wide changes is what we have NixOS modules for.
