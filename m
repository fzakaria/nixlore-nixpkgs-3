From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] GCE updates to ntp server and to fetch all ssh keys
Date: Wed, 21 Jan 2015 10:01:50 +0000
Message-ID: <5515.c70811851@nixpkgs.nixlore.dev>
In-Reply-To: <5515@nixpkgs.nixlore.dev>
References: <5515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5515#issuecomment-70811851
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oconnorr Ok I understand now about the SSH keys, and in that case I think some further changes need to be made (in a different PR):
- Don't download files to `/root/`, instead use `mktemp`. With the umask there's no exposure.
- Don't download files if `k.path` already exists

yesno?
