From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.openntpd: don't spam systemd journal
Date: Mon, 20 Feb 2017 21:02:23 +0000
Message-ID: <22903.c281180559@nixpkgs.nixlore.dev>
In-Reply-To: <22903@nixpkgs.nixlore.dev>
References: <22903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22903#issuecomment-281180559
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be more clear, this PR is preventing openntpd from outputting messages every few minutes, each time it receives a response from an NTP server. This seems useful for debugging purposes, but that's not what we normally want. 

Instead, it tells openntpd to start in the traditional server mode of operation (using a forking model), which makes openntpd only output log messages for important events.
