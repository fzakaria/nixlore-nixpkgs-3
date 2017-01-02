From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: provide /etc/hostname
Date: Mon, 02 Jan 2017 13:18:34 +0000
Message-ID: <21566.c269971449@nixpkgs.nixlore.dev>
In-Reply-To: <21566@nixpkgs.nixlore.dev>
References: <21566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21566#issuecomment-269971449
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought we wanted as little mutable stuff in /etc as possible, unless it makes sense. (eg. a service that can reconfigure itself without restarting)

This PR creates an immutable /etc/hostname file, like most other files in /etc created by NixOS. (It'll be a symlink to /etc/static/hostname which in turn is a symlink to /nix/store/xybf7pjnnr1nq2j7apbx1110zqhx7qa1-etc-hostname.)

> In this case the contents of /etc/hostname might not even match what is returned by hostname(2).

Correct. That's why systemd has the concept of static vs transient hostname. The static name is stored in /etc/hostname and the transient (dynamic) hostname is the one stored in the kernel. See https://www.freedesktop.org/wiki/Software/systemd/hostnamed/.
