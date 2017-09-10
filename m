From: "gwitmond" <gwitmond@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] Silently ignored networking.nameservers setting #29202
Date: Sun, 10 Sep 2017 13:44:19 +0000
Message-ID: <29205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29205
X-GitHub-Login: gwitmond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's better to break with a comment than to silently ignore a user's setting.

###### Motivation for this change

The networking configuration set the resolver configuration (/etc/resolv.conf) to use 127.0.0.1 as the nameserver when the services.bind.enable is set to true. Or when services.dnsmasq.resolveLocalQueries is enabled.

This PR adds an assertion to verify if the user set the networking.nameservers options when either service is enabled. This makes it clear that the user cannot set the nameservers for the resolver.


###### Things done

- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] Linux

- [ ] Tested according to 'steps to reproduce' in issue #29202.`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29205
base-commit: 07425e43edc92ee20cd72ba363c742a169cc440a
