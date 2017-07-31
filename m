From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Kdeconnect: add sshfs dependency and provide NixOS module
Date: Mon, 31 Jul 2017 18:39:12 +0000
Message-ID: <27806.r53301617@nixpkgs.nixlore.dev>
In-Reply-To: <27806@nixpkgs.nixlore.dev>
References: <27806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27806#pullrequestreview-53301617
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR. I am not in favor of merging these changes but will keep it open for feedback from others.

- `kdeconnect` can indeed use `sshfs` but I don't think we should make this a required dependency as its not essential for its operation, its just for a certain feature. By installing the program yourself, it ends up on your path and it will function. Yet at the same time, its a tiny package that is added.

- Having a module is convenient as you just flip a switch and it will work. However, it is my understanding that modules are not intended for user applications but for system services. Furthermore, modules adding programs to `environment.systemPackages` is somewhat frowned upon as well, even though it is done so extensively in Nixpkgs. https://github.com/NixOS/nixpkgs/issues/12575
