From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Compute Engine image fails to fetch SSH keys
Date: Fri, 31 Mar 2017 03:10:37 +0000
Message-ID: <24273.c290604096@nixpkgs.nixlore.dev>
In-Reply-To: <24273@nixpkgs.nixlore.dev>
References: <24273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24273#issuecomment-290604096
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and if it does fetch keys, it sets them as the `authorized_keys`
for the superuser `root`, when Google Compute Engine wants no-one to
log in as `root` [(1)], instead seeming to want new user accounts
created for each Google user account given access to the Google Cloud
Platform project.

[(1)]: <https://cloud.google.com/compute/docs/instances/ssh-keys#root>
