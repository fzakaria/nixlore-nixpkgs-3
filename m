From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl reload causes Prosody to read wrong configuration file
Date: Fri, 05 Jun 2020 08:23:00 +0000
Message-ID: <72367.c639334524@nixpkgs.nixlore.dev>
In-Reply-To: <72367@nixpkgs.nixlore.dev>
References: <72367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72367#issuecomment-639334524
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I found out why I don't have this issue. Back then (tm) when I set up my prosody, I found out that reloading does not update the certificate correctly, so I told my acme client to `systemctl restart prosody` after a successful renewal. Maybe this is an acceptable workaround for you.
