From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use upstream systemd unit files?
Date: Sun, 06 Apr 2014 21:23:59 +0000
Message-ID: <1936.c39681803@nixpkgs.nixlore.dev>
In-Reply-To: <1936@nixpkgs.nixlore.dev>
References: <1936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1936#issuecomment-39681803
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hardcoding /usr in a unit is a bug. Packages generally take a --prefix of some sort, but few people, for some odd reason, consider systemd units, udev rules etc. to follow the same rules. But if they provide a --prefix, it's a bug to not also use that prefix in the unit file :-)
