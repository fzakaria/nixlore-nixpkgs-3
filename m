From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: don't autoenable gdm
Date: Tue, 09 Oct 2018 10:48:30 +0000
Message-ID: <48080.c428146836@nixpkgs.nixlore.dev>
In-Reply-To: <48080@nixpkgs.nixlore.dev>
References: <48080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48080#issuecomment-428146836
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Auto-enabling needs more logic than I thought. So we can enable gdm automatically if someone doesn't enable any other display-manager and light-dm is only by default enabled. Same for sddm/plasma.

But the easy fix is first to remove the gdm activation and cherry-pick this commit also to 18.09.
