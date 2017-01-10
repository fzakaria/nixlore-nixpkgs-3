From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeWrapper: postpone /share linking till final buildEnv
Date: Tue, 10 Jan 2017 16:08:22 +0000
Message-ID: <21771.c271617396@nixpkgs.nixlore.dev>
In-Reply-To: <21771@nixpkgs.nixlore.dev>
References: <21771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21771#issuecomment-271617396
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in 9d35918f1a0a5a9e1805f960f65216d25644ce11.

`propagated-user-env-packages` needs to be a list of packages separated by a single space only, but the packages were separated by newlines, so `buildEnv` would take only the first one.
