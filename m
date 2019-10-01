From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Tue, 01 Oct 2019 23:47:33 +0000
Message-ID: <62137.c537276695@nixpkgs.nixlore.dev>
In-Reply-To: <62137@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#issuecomment-537276695
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except for the confusing quoting, I do not see any issue at a glance. I would suggest using a patch file with `substituteAll`, since that will make the future need for change obvious by being unable to apply the patch, and also because it is much more elegant. Either way, you should neve override `patchPhase`, as it will silently break `patches` attribute.
