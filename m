From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtmanager: Fix python import error
Date: Sun, 04 Jun 2017 15:11:14 +0000
Message-ID: <26375.c306045923@nixpkgs.nixlore.dev>
In-Reply-To: <26375@nixpkgs.nixlore.dev>
References: <26375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26375#issuecomment-306045923
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Likely caused by https://github.com/NixOS/nixpkgs/commit/aa86d9fa7a93023f6c54f45631505375dc628b91.

By including the current `$PYTHONPATH`, you will also include the `site-packages` of packages that are only required during build-time. Whether that is relevant in this case I do not know.
