From: "griff" <griff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awstats: drop module
Date: Sun, 10 Nov 2019 16:49:40 +0000
Message-ID: <72961.c552212094@nixpkgs.nixlore.dev>
In-Reply-To: <72961@nixpkgs.nixlore.dev>
References: <72961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72961#issuecomment-552212094
X-GitHub-Login: griff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aristaeus it is now [mail-awstats.nix](https://gist.github.com/griff/09e7de290a83528341fddc04ed9d902b).

Please note that it is very hacky and only works for postfix and though there are options for multiple domains it only collects statistics for all the configured postfix domains combined. And if the journald log is very large the first time the hourly service is run it will be very slow because it reads the log twice.
