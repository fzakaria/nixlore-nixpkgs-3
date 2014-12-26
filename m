From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: preserve $MODULE_DIR
Date: Fri, 26 Dec 2014 21:07:46 +0000
Message-ID: <5466.c68158169@nixpkgs.nixlore.dev>
In-Reply-To: <5466@nixpkgs.nixlore.dev>
References: <5466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5466#issuecomment-68158169
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't follow. Even without this PR, users can still `sudo MODULE_DIR=/something/bad modprobe`. And that's not a security risk, unless modprobe is setuid. And if it is setuid (which it probably shouldn't, because it reads untrusted $MODULE_DIR...), the security issue is with _modprobe_ and not with the fact that MODULE_DIR was allowed to "pass through" sudo.

I still don't think there is a security issue with this PR, unless you can give a more specific example.
