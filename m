From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-journal-gatewayd: add systemd-journal group
Date: Sun, 28 Dec 2014 13:44:27 +0000
Message-ID: <5486.c68207413@nixpkgs.nixlore.dev>
In-Reply-To: <5486@nixpkgs.nixlore.dev>
References: <5486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5486#issuecomment-68207413
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-1 for this PR. After reading systemd README file, I believe we are using the correct setfacl command line already. But for some reason our systemd tmpfiles.d config isn't correct (or is not run...), which causes /var/log/journal/<machine-id> directory to not have group ownership for "systemd-journal" and the "set group id" bit is missing. See #2865 for details.
