From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Wed, 14 Dec 2016 16:47:41 +0000
Message-ID: <21150.c267086696@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-267086696
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any guarantees which glibc gives on ABI stability of NSS modules? If yes, we may want weaken path requirements (ideally it would be just `/run/nss-modules/` if ABI hasn't changed and is guaranteed to be forward-compatible, but we can do e.g. `/run/nss-modules/${glibc.version}/`). This is to ease pain when having packages compiled against different glibc versions in the system (e.g. right after the switch, or from `nix-env`).
