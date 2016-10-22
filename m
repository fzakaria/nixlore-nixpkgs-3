From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow access to /dev/net/tun inside containers (port to 16.09)
Date: Sat, 22 Oct 2016 11:32:10 +0000
Message-ID: <19523.c255523148@nixpkgs.nixlore.dev>
In-Reply-To: <19523@nixpkgs.nixlore.dev>
References: <19523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19523#issuecomment-255523148
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct me if I'm wrong, but https://github.com/NixOS/nixpkgs/pull/18822 _added_ the ability to run openvpn in containers, and before that it was impossible. In that sense, it is a feature addition and not a bug fix. In fact, the features being added are:
- Specify arbitrary capabilities
- Specify arbitrary devices available

While I hear the pain from not having these features, in that you can't run openvpn in the container, it is similar to saying it is a bug that you cannot run frotz in stable either, which is a new package introduced in unstable.

---

It is also a fairly large and invasive change. This is pretty tough to backport to our stable release, as we very much want to keep it stable. It would require extensive and careful testing to port.
