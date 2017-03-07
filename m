From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: createHome does not set permissions
Date: Tue, 07 Mar 2017 23:15:07 +0000
Message-ID: <23619.c284891967@nixpkgs.nixlore.dev>
In-Reply-To: <23619@nixpkgs.nixlore.dev>
References: <23619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23619#issuecomment-284891967
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see this borne out in the logic: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/update-users-groups.pl#L180 (the only reference to `createHome`). A quick glance at that suggests to me that it won't modify the permissions if the dir exists, though I've not studied the code carefully, so take that with a pinch of salt.
