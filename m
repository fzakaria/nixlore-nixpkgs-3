From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-node-exporter.service does not start
Date: Tue, 18 Jun 2019 16:13:32 +0000
Message-ID: <63383.c503205981@nixpkgs.nixlore.dev>
In-Reply-To: <63383@nixpkgs.nixlore.dev>
References: <63383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63383#issuecomment-503205981
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the research.

There was a trailing backslash `\`. the last line shouldn't contain one.  Systemd's parser probably got stricter in this and hence the failure. Putting everything on one line should indeed work.  Or otherwise, just the `extraFlags` on one line. if we want to maintain the 'readability' of the command

That is:

```diff
- ${concatStringSep " \\\n" " cfg.extraFlags}
+ ${concatStringSep " " cfg.extraFlags}
