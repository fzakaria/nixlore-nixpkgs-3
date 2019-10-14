From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos testing for NetworkManager
Date: Mon, 14 Oct 2019 23:11:18 +0000
Message-ID: <71151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71151
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
NetworkManager is a particularly important component and we don't have any tests for it that could block a channel advance.  

In particular, a change can happen on nixos-unstable leaving users without functioning networking, and while rollbacks are possible it isn't an excuse to allow that to reach production systems. NixOS doesn't produce [a failsafe generation](https://github.com/cleverca22/nixos-configs/blob/5a52e0f94081361fa9d2cbfcd4f7722d442486c7/rescue_boot.nix) either.

Manual testing is also cumbersome if we want to make a new stable release.

Upstream NetworkManager does have some integration testing
* https://github.com/NetworkManager/NetworkManager-ci

but obviously not useful to us.

I think to start, if we at least had a test that verifies the services start without issues would be great.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71151
