From: "krav" <krav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: localtimed fails to set time zone
Date: Fri, 06 Jan 2023 16:22:10 +0000
Message-ID: <68489.c1373860132@nixpkgs.nixlore.dev>
In-Reply-To: <68489@nixpkgs.nixlore.dev>
References: <68489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68489#issuecomment-1373860132
X-GitHub-Login: krav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On `unstable` this seems to conflict with having `time.timeZone` set. This disables setting timezone through `timedatectl` and localtimed reports "Failed to set timezone: <tz>".

Removing `time.timeZone` fixes localtimed.
