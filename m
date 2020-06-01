From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildkite service fails to start when secrets aren't globally readable
Date: Mon, 01 Jun 2020 07:02:45 +0000
Message-ID: <64670.c636652250@nixpkgs.nixlore.dev>
In-Reply-To: <64670@nixpkgs.nixlore.dev>
References: <64670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64670#issuecomment-636652250
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no obvious solution here.

Either override the service and set `PermissionsStartOnly=true` or chown the files to be owned by the service UID.
